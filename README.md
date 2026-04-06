# 🌌 Universe Database Schema

A relational database model representing a simplified, interconnected segment of a galaxy cluster. This repository contains the full PostgreSQL schema and seeded data for the `universe` database.

This project serves as a demonstration of advanced SQL schema design, focusing on data integrity, complex relationships, and adherence to strict naming conventions.

## 🚀 Features & Concepts Demonstrated

*   **Relational Integrity:** Implements cascading foreign key constraints across five interconnected tables (`galaxy` $\to$ `star` $\to$ `planet` $\to$ `moon`).
*   **Data Typing:** Utilizes a comprehensive set of PostgreSQL types, including `NUMERIC`, `TEXT`, `BOOLEAN`, and `INT`.
*   **Constraints:** Enforces primary keys (`*_id`), unique constraints (on all `name` columns), and non-nullability rules at the schema level.
*   **Scalability:** Schema is designed to handle hierarchical relationships common in scientific datasets.

## 🛠️ Setup & Usage

1.  **Prerequisites:** PostgreSQL installed and running.
2.  **Execution:** Connect to your PostgreSQL client and run the provided `.sql` file.

```bash
# Example connection command
psql -U your_user -d universe < schema_dump.sql
```

## 📚 Schema Overview

The database contains five core tables:

*   **`galaxy`**: Top-level container.
*   **`constellation`**: Contextual grouping (Added to meet minimum table count).
*   **`star`**: References `galaxy`.
*   **`planet`**: References `star`.
*   **`moon`**: References `planet`.

**Note:** All data is seeded to meet minimum row counts (Galaxy $\ge 6$, Planet $\ge 12$, Moon $\ge 20$).
