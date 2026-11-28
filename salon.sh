#! /bin/bash

set -e

echo
echo "~~~~~ MY SALON ~~~~~"
echo
echo "Welcome to My Salon, how can I help you?"
echo

show_services() {
  psql -U freecodecamp -d salon -Atc "SELECT service_id || ') ' || name FROM services ORDER BY service_id"
}

get_service_name() {
  psql -U freecodecamp -d salon -At -v service_id="$SERVICE_ID_SELECTED" <<'SQL'
SELECT name FROM services WHERE service_id::text = :'service_id';
SQL
}

show_services

if ! read SERVICE_ID_SELECTED; then
  exit 1
fi
SERVICE_NAME=$(get_service_name)

while [[ -z "$SERVICE_NAME" ]]; do
  echo
  echo "I could not find that service. What would you like today?"
  show_services
  if ! read SERVICE_ID_SELECTED; then
    exit 1
  fi
  SERVICE_NAME=$(get_service_name)
done

echo
echo "What's your phone number?"
if ! read CUSTOMER_PHONE; then
  exit 1
fi

CUSTOMER_ID=$(psql -U freecodecamp -d salon -At -v customer_phone="$CUSTOMER_PHONE" <<'SQL'
SELECT customer_id FROM customers WHERE phone = :'customer_phone';
SQL
)

if [[ -z "$CUSTOMER_ID" ]]; then
  echo
  echo "I don't have a record for that phone number, what's your name?"
  if ! read CUSTOMER_NAME; then
    exit 1
  fi
  CUSTOMER_ID=$(psql -U freecodecamp -d salon -qAt -v customer_phone="$CUSTOMER_PHONE" -v customer_name="$CUSTOMER_NAME" <<'SQL'
INSERT INTO customers (phone, name) VALUES (:'customer_phone', :'customer_name') RETURNING customer_id;
SQL
)
else
  CUSTOMER_NAME=$(psql -U freecodecamp -d salon -At -v customer_id="$CUSTOMER_ID" <<'SQL'
SELECT name FROM customers WHERE customer_id = :'customer_id';
SQL
)
fi

echo
echo "What time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
if ! read SERVICE_TIME; then
  exit 1
fi

psql -U freecodecamp -d salon -v customer_id="$CUSTOMER_ID" -v service_id="$SERVICE_ID_SELECTED" -v service_time="$SERVICE_TIME" >/dev/null <<'SQL'
INSERT INTO appointments (customer_id, service_id, time) VALUES (:'customer_id', :'service_id', :'service_time');
SQL

echo
echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
