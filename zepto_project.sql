-- create database
CREATE DATABASE IF NOT EXISTS zepto_sql_project;
USE zepto_sql_project;

-- Data Exploration
-- Count of rows
SELECT count(*) FROM  zepto;

-- Sample Data
SELECT * FROM zepto LIMIT 10;

-- Null Values
SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
availableQuantity IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

-- Different product categories
SELECT DISTINCT category 
FROM zepto 
ORDER BY category;

-- Products in stock and out of stock
SELECT outOfStock, COUNT(Sku_id)
FROM zepto
GROUP BY outOfStock;

-- Product names present multiple times
SELECT name, COUNT(Sku_id) as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(Sku_id) > 1
ORDER BY COUNT(Sku_id) DESC;

-- Data Cleaning

-- Product with price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto
WHERE mrp = 0;

-- Convert paise to rupees
/*UPDATE zepto
SET mrp = mrp/100, discountedSellingPrice = discountedSellingPrice/100;*/

SELECT mrp, discountedSellingPrice FROM zepto;

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;

-- Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name, mrp
FROM zepto
WHERE outOfStock = 'TRUE' AND mrp > 300
ORDER BY mrp DESC;

-- Q3.Calculate Estimated Revenue for each category
SELECT category, SUM(discountedSellingPrice * availableQuantity) AS TotalRevenue
FROM zepto
GROUP BY category
ORDER BY TotalRevenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, ROUND(AVG(discountPercent),2) AS Avg_discount
FROM zepto
GROUP BY category
ORDER BY Avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice, ROUND((discountedSellingPrice/weightInGms),2) AS PricePerGm
FROM zepto
WHERE weightInGms >= 100
ORDER BY PricePerGm;

-- Q7. Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'LOW'
	WHEN weightInGms < 5000 THEN 'MEDIUM'
    ELSE 'BULK'
    END AS weight_category
FROM zepto;

-- Q8.What is the Total Inventory Weight Per Category
SELECT category, SUM(weightInGms * availableQuantity) AS tot_weight
FROM zepto
GROUP BY category
ORDER BY tot_weight;






















