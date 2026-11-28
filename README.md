# Salon Appointment Scheduler

A PostgreSQL and Bash project developed as part of the freeCodeCamp Relational Database Certification.

This project implements a command-line salon appointment scheduler that manages customers, salon services, and appointments using a relational PostgreSQL database and a Bash script.

## Project Overview

The application allows customers to:
- View available salon services.
- Select a service by its ID.
- Register as a new customer using their phone number and name.
- Be recognized as an existing customer through their phone number.
- Schedule an appointment by specifying a preferred time.

The application retrieves and stores customer and appointment information in a PostgreSQL database.

## Database Structure

The database is named `salon` and contains three relational tables.

### 1. customers

Stores customer information.

| Column | Data Type | Constraints |
|---|---|---|
| customer_id | SERIAL | Primary Key |
| phone | VARCHAR | UNIQUE, NOT NULL |
| name | VARCHAR | NOT NULL |

### 2. services

Stores the salon services available for booking.

| Column | Data Type | Constraints |
|---|---|---|
| service_id | SERIAL | Primary Key |
| name | VARCHAR | NOT NULL |

Initial services:

| service_id | Service |
|---:|---|
| 1 | cut |
| 2 | color |
| 3 | perm |
| 4 | style |
| 5 | trim |

### 3. appointments

Stores scheduled appointments and their relationships to customers and services.

| Column | Data Type | Constraints |
|---|---|---|
| appointment_id | SERIAL | Primary Key |
| customer_id | INT | Foreign Key |
| service_id | INT | Foreign Key |
| time | VARCHAR | NOT NULL |

Relationships:
- `appointments.customer_id` references `customers.customer_id`.
- `appointments.service_id` references `services.service_id`.

## Application Workflow

The `salon.sh` script performs the following operations:

1. Displays the available salon services with their corresponding IDs.
2. Prompts the user to select a service.
3. Validates the selected service and redisplays the list if the selection is invalid.
4. Requests the customer's phone number.
5. Checks whether the customer already exists in the database.
6. Registers new customers when no matching phone number is found.
7. Retrieves existing customer information without requesting their name again.
8. Requests the preferred appointment time.
9. Inserts the appointment using the appropriate customer and service IDs.
10. Displays a confirmation message after successful appointment creation.

Example confirmation:

```text
I have put you down for a cut at 10:30, Fabio.
```

## SQL Concepts Demonstrated

- Relational database design
- Primary keys and SERIAL identifiers
- Foreign keys and referential integrity
- UNIQUE and NOT NULL constraints
- SELECT statements and conditional filtering
- INSERT statements
- Retrieving generated IDs
- Relationships between database tables

## Bash Scripting Concepts Demonstrated

- Bash scripts and shebangs
- Variables and command substitution
- User input using `read`
- Conditional statements and loops
- Functions
- Executing PostgreSQL commands from Bash
- Capturing database query results
- Input validation and application flow
- Executable file permissions

## Technologies Used

- PostgreSQL
- SQL
- Bash
- Linux command-line environment
- freeCodeCamp CodeRoad

## Project Files

| File | Description |
|---|---|
| `salon.sh` | Bash application for managing salon appointments |
| `salon.sql` | PostgreSQL database backup containing the database structure and data |

## Running the Project

### Prerequisites

- PostgreSQL
- Bash shell
- A PostgreSQL user with the required database permissions

### Restore the Database

Restore the database from the provided SQL dump:

```bash
psql -U postgres < salon.sql
```

The dump includes database creation and restoration commands.

### Run the Application

Grant executable permission:

```bash
chmod +x salon.sh
```

Execute the scheduler:

```bash
./salon.sh
```

The script connects to the `salon` database using the `freecodecamp` PostgreSQL user.

## Verification

The project was validated using the freeCodeCamp automated test suite.

**Test results:**
- 21 tests passed
- 0 tests failed
- 0 tests skipped

The tests verified database structure, primary and foreign key relationships, service records, customer registration, existing customer lookup, appointment creation, input handling, and confirmation messages.

## Learning Outcomes

This project provided practical experience in designing relational databases, implementing foreign key relationships, writing SQL queries, integrating PostgreSQL with Bash scripts, handling user input, and automating database operations through a command-line application.

Completed as part of the freeCodeCamp Relational Database Certification curriculum.

[freeCodeCamp](https://www.freecodecamp.org/)
