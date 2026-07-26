<div align="center">

# EyeCare Database

**A relational database for an eyewear retail business — modeling customers, products, and orders in MySQL, with reporting queries for sales analysis.**

![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-2EA44F?style=for-the-badge)

</div>

---

## Table of Contents
- [Overview](#overview)
- [Entity-Relationship Diagram](#entity-relationship-diagram)
- [Database Schema](#database-schema)
- [Key Features](#key-features)
- [Tech Stack](#tech-stack)
- [Skills Demonstrated](#skills-demonstrated)
- [Sample Queries](#sample-queries)
- [Author](#author)

---

## Overview

Models the sales operations of an eyewear (eyecare) retail business — tracking customers, products, and the orders that link them. Built to practice normalized relational design, multi-table joins, subqueries, and reusable reporting views for business-style data analysis.

## Entity-Relationship Diagram

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_PRODUCT : contains
    PRODUCT ||--o{ ORDER_PRODUCT : included_in

    CUSTOMER {
        int Customer_ID PK
        varchar First_Name
        varchar Last_Name
        varchar Phone
    }
    ORDERS {
        int Order_ID PK
        date Order_Date
        decimal Total_Price
        int Customer_ID FK
    }
    PRODUCT {
        int Product_ID PK
        varchar Brand
        varchar Type
        decimal Price
    }
    ORDER_PRODUCT {
        int Order_ID FK
        int Product_ID FK
    }
```

**How to read it:** `PK` marks the primary key of each table, and `FK` marks a foreign key linking to another table's primary key. `CUSTOMER`, `PRODUCT`, and `ORDERS` are the three main entities. `ORDER_PRODUCT` is a junction table linking orders to the products they contain, allowing a single order to include multiple products without duplicating data.

## Database Schema

| Table | Description | Records |
|---|---|---|
| `CUSTOMER` | Customer identity and contact info | 5 |
| `PRODUCT` | Product catalog — brand, type, price | 5 |
| `ORDERS` | Orders placed, linked to a customer | 5 |
| `ORDER_PRODUCT` | Junction table linking orders to products | 5 |

## Key Features

- Normalized 4-table schema with primary and foreign key constraints
- Full DDL/DML scripts — table creation, constraints, and data population
- 4-table JOIN for a complete order-history report (customer + product + order details)
- Aggregate reporting with `COUNT` and `SUM`, grouped per customer
- `AVG()` subquery to flag orders priced above the average order value
- Reusable `VIEW` (`Customer_Orders_View`) for quick, reporting-ready data access

## Tech Stack

`MySQL` · `DDL/DML` · `Joins` · `Subqueries` · `Views` · `Aggregate Functions`

## Skills Demonstrated

- **Relational Database Design** — normalizing business data into linked, constraint-enforced tables
- **Data Analysis via SQL** — using `GROUP BY`, `SUM`, `COUNT`, and subqueries to answer business questions
- **Multi-Table Joins** — combining data across four related tables into a single report
- **Reporting & Views** — building reusable, query-ready views for repeated analysis

## Sample Queries

<details>
<summary><strong>Click to expand example queries</strong></summary>

```sql
-- Total orders and spending per customer
SELECT Customer_ID, COUNT(*) AS Total_Orders, SUM(Total_Price) AS Total_Amount
FROM ORDERS
GROUP BY Customer_ID;

-- Orders priced above the average order value
SELECT Order_ID, Total_Price
FROM ORDERS
WHERE Total_Price > (SELECT AVG(Total_Price) FROM ORDERS);

-- Reporting view: customer + order info
SELECT * FROM Customer_Orders_View;
```

</details>

## Author

**Wajd Sameer Al Luhaybi**
Computer Science Student | Data Analysis & Software Development

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/wajd-al-luhaibi-9194a1396)
[![Email](https://img.shields.io/badge/Email-D14836?style=flat-square&logo=gmail&logoColor=white)](mailto:wajdalharbics@gmail.com)
