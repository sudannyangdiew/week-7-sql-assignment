# Week 7 Assignment: Database Design and Normalization

## Overview
This repository contains the SQL solutions for the **Week 7 Assignment: Database Design and Normalization**, demonstrating how to normalize unnormalized and partially dependent relational tables into **First Normal Form (1NF)** and **Second Normal Form (2NF)**.

## Project Structure
```text
week-7-sql-assignment/
├── README.md
└── answer.sql
```

## Solutions Summary
1. **Question 1 — First Normal Form (1NF):**
   - Eliminated multi-valued cells in `Products` by creating `ProductDetail_1NF` with atomic values (one product per row) and composite primary key `(OrderID, Product)`.
2. **Question 2 — Second Normal Form (2NF):**
   - Identified the partial dependency where `CustomerName` depended only on `OrderID` rather than the full composite key `(OrderID, Product)`.
   - Split the data into `Orders` (`OrderID` PK, `CustomerName`) and `OrderItems` (`(OrderID, Product)` PK, `Quantity`, with `OrderID` referencing `Orders(OrderID)`).

## How to Run
1. Select or create a target database in MySQL (e.g., `CREATE DATABASE IF NOT EXISTS normalization_db; USE normalization_db;`).
2. Execute the script in MySQL Workbench or via the terminal:
   ```bash
   mysql -u root -p < answer.sql
   ```
