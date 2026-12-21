# zepto-inventory-sql-analysis
SQL data exploration, cleaning, and business analysis of Zepto inventory data using MySQL.

# Zepto Inventory Analysis Using SQL

## Project Overview

This project focuses on exploring and analysing Zepto inventory data using MySQL. The objective is to understand product pricing, discount patterns, stock availability, and category-wise inventory metrics through SQL queries.

## Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## Dataset

The dataset was sourced from Kaggle.

Dataset link: [https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data?select=zepto_v2.csv](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset/data?select=zepto_v2.csv)

The dataset contains product-level information, including:

- Product name and category
- MRP and discounted selling price
- Discount percentage
- Available quantity
- Product weight
- Stock availability

## Project Workflow

### 1. Data Exploration

- Checked total number of records.
- Examined sample records.
- Identified NULL values.
- Explored distinct product categories.
- Analysed in-stock and out-of-stock products.
- Identified product names appearing multiple times.

### 2. Data Cleaning

- Identified products with zero pricing values.
- Removed records with invalid MRP values.
- Reviewed price conversion from paise to rupees.

### 3. Business Analysis

The project addresses the following business questions:

1. What are the top 10 best-value products based on discount percentage?
2. Which high-MRP products are out of stock?
3. What is the estimated inventory value for each category?
4. Which products have an MRP greater than ₹500 and a discount below 10%?
5. Which five categories offer the highest average discount?
6. What is the price per gram of products weighing at least 100 grams?
7. How can products be categorised into Low, Medium, and Bulk weight groups?
8. What is the total inventory weight for each category?

## SQL Concepts Used

- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM, AVG
- CASE WHEN
- ROUND
- LIMIT
- ALTER TABLE and primary keys
- UPDATE and DELETE

## How to Run the Project

1. Download the dataset from Kaggle.
2. Open MySQL Workbench.
3. Create the database and import the CSV into a table named `zepto`.
4. Ensure the table structure matches the SQL script.
5. Open `zepto_project.sql`.
6. Execute the queries in the appropriate order.

## Project Structure

- `README.md` – Project documentation
- `zepto_project.sql` – SQL queries and analysis

## Author

Pranay
