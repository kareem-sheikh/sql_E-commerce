# E-Commerce Order Analysis using SQL

A data analytics project that uses MySQL to answer business questions about customers, orders, products and revenue for an e-commerce store.

## Objective

To study a sample e-commerce dataset and find:

- Who the most valuable and most frequent customers are
- How orders and revenue change over time
- How often orders are cancelled
- Which products and categories customers buy

## Dataset

A sample dataset with six related tables, covering orders from 2023 to 2026.

| Table | Description | Rows |
|---|---|---|
| `customers` | Customer name, email, location and signup date | 26 |
| `products` | Product name, category, price and cost | 30 |
| `orders` | Order date, status and total amount | 77 |
| `order_items` | Products, quantity and unit price in each order | 200 |
| `payments` | Payment method, amount and status | 77 |
| `shipping` | Carrier, shipping dates and delivery status | 63 |

**Relationships**

- One customer can place many orders.
- Each order can have many order items, and each item refers to one product.
- Payments and shipping records are linked to orders.

## Questions Answered

1. Which customers placed more than 5 orders?
2. What is the second-highest order value?
3. Which customers never placed an order?
4. Which products have never been purchased?
5. What is the total revenue from completed orders?
6. How many orders were placed each month?
7. What is the average order value?
8. Which orders are Low, Medium or High value?
9. When were each customer's first and most recent orders?
10. Who are the top 10 customers by spending on completed orders?
11. What is the average order value for each customer?
12. Which products sold more than 100 units?
13. Which customers' latest order is larger than their average order?
14. What percentage of orders were cancelled?
15. Which month had the highest revenue?
16. Which customers bought from at least 3 product categories?

## Key Findings

| Metric | Result |
|---|---|
| Revenue from completed orders | 99,356.27 |
| Average order value (all statuses) | 1,693.40 |
| Cancelled orders | 10 of 77 (12.99%) |
| Best month by completed revenue | January 2024 (7,730.98) |
| Top customer by completed spending | Chris Anderson (14,174.46) |
| Customers with more than 5 orders | 2 |
| Customers who never ordered | 4 |
| Customers who bought from 3 or more categories | 16 |

All 30 products were purchased at least once. None sold more than 100 units; the highest was 57.

## SQL Concepts Used

- Joins (`INNER JOIN`, `LEFT JOIN`)
- Aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- `GROUP BY` and `HAVING`
- Subqueries
- Common Table Expressions (CTEs)
- Window functions (`DENSE_RANK`, `ROW_NUMBER`)
- `CASE WHEN`
- Date formatting with `DATE_FORMAT`

## Project Files

| File | Purpose |
|---|---|
| `01_schema_and_data.sql` | Creates the database and tables, then inserts the data |
| `02_analysis_queries.sql` | Queries for all 16 questions |

## How to Run

1. Install MySQL 8.0 or later, with MySQL Workbench if you prefer a visual tool.
2. Run `01_schema_and_data.sql`. Note that it drops and recreates these six tables in `ecommerce_db`.
3. Run `02_analysis_queries.sql`.

## Author

**Kareem**, B.Tech graduate interested in data analytics
