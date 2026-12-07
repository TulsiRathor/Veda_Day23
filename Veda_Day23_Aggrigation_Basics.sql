USE veda_internship;

SHOW tables;
SELECT * FROM products;
-- Q:1 Write a query to count the total number of products.
SELECT COUNT(productID) AS Total_Products FROM products;

-- Q:2 Find the total units in stock across all products.
SELECT SUM(unitPrice) FROM products;

-- Q:3 Calculate the average unit price of all products.
SELECT AVG(unitPrice) AS avg_price FROM products;

-- Q:4 Find the highest unit price among all products.
SELECT MAX(unitPrice) AS max_Price FROM products;

-- Q:5 Count the number of customers in each country.
SELECT country,COUNT(customerID) AS Total_customer FROM customers
GROUP BY country;

-- Q:6 Find the average product price for each CategoryID.
SELECT categoryID,AVG(unitPrice) AS Avg_Price FROM products
GROUP BY categoryID;

-- Q:7 Calculate the total units in stock for each CategoryID.
SELECT categoryID,SUM(unitPrice) as Total FROM products
GROUP BY categoryID;

-- Q:8 Find the number of orders placed by each CustomerID.
SELECT customerID,COUNT(orderID) AS Total_orders FROM orders
GROUP BY customerID;

-- Q:9 Count how many products have a NULL value in UnitPrice.
SELECT COUNT(*) FROM products
WHERE unitPrice is NULL;

-- Q:10 Compare COUNT(*) and COUNT(UnitPrice) to understand how NULL values affect counting.
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(UnitPrice) AS Non_Null_UnitPrices
FROM Products;

-- Q:11 Find the lowest unit price among all products.
SELECT MIN(unitPrice) AS Min_price FROM products;

-- Q:12 Count the total number of orders.
SELECT COUNT(*) AS Total_Orders FROM orders;

-- Q:13 Find the latest order date.
SELECT MAX(orderDate) AS latest_ord_Date FROM orders;

-- Q:14 Find the earliest order date.
SELECT MIN(orderDate) AS earliest_ord_Date FROM orders; 