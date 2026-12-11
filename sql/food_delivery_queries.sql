-- Food Delivery Analysis: MySQL queries
-- Tables: orders, customers, restaurants

USE food_delivery;

-- ============ 1. Basic filtering and sorting ============
SELECT * FROM orders;
SELECT Order_Value FROM orders WHERE Order_Value > 500;
SELECT * FROM orders WHERE City = 'Mumbai' AND Order_Value > 1000;
SELECT * FROM orders WHERE Order_Status = 'Cancelled' OR Order_Status = 'Pending';
SELECT DISTINCT Payment_Method FROM orders;
SELECT * FROM orders ORDER BY Order_Value DESC LIMIT 10;
SELECT * FROM orders ORDER BY Order_Value ASC LIMIT 5;

-- ============ 2. Aggregate functions ============
SELECT SUM(Order_Value) AS Total_Revenue FROM orders;
SELECT AVG(Order_Value) AS Average_Order_Value FROM orders;
SELECT MIN(Order_Value) AS Lowest_Value FROM orders;
SELECT MAX(Order_Value) AS Highest_Value FROM orders;
SELECT COUNT(*) AS Total_Orders FROM orders;

-- ============ 3. GROUP BY, ORDER BY, HAVING ============
SELECT City, SUM(Order_Value) AS Total FROM orders GROUP BY City;
SELECT City, COUNT(*) AS Orders FROM orders GROUP BY City;
SELECT City, AVG(Order_Value) AS Average FROM orders GROUP BY City;
SELECT Order_Status, SUM(Order_Value) AS Total FROM orders GROUP BY Order_Status;
SELECT Payment_Method, COUNT(*) AS Orders FROM orders GROUP BY Payment_Method;

SELECT City, SUM(Order_Value) AS Total FROM orders GROUP BY City ORDER BY Total DESC;
SELECT City, AVG(Order_Value) AS Average FROM orders GROUP BY City ORDER BY Average ASC;
SELECT Payment_Method, COUNT(*) AS Orders FROM orders GROUP BY Payment_Method ORDER BY Orders DESC;

SELECT City, SUM(Order_Value) AS Total FROM orders GROUP BY City HAVING Total > 200000;
SELECT City, COUNT(*) AS Orders FROM orders GROUP BY City HAVING Orders > 200;

-- ============ 4. CASE WHEN: order segmentation ============
SELECT Order_ID, Order_Value,
  CASE
    WHEN Order_Value >= 1500 THEN 'High Value'
    WHEN Order_Value >= 800 THEN 'Medium Value'
    ELSE 'Low Value'
  END AS Order_Category
FROM orders;

-- ============ 5. Joins ============
SELECT * FROM orders
INNER JOIN customers ON orders.Customer_ID = customers.Customer_ID;

SELECT Order_ID, Order_Value, Customer_Type
FROM orders
INNER JOIN customers ON orders.Customer_ID = customers.Customer_ID;

SELECT * FROM orders
LEFT JOIN customers ON orders.Customer_ID = customers.Customer_ID;

SELECT Customer_Type, SUM(Order_Value) AS Total_Revenue
FROM orders
INNER JOIN customers ON orders.Customer_ID = customers.Customer_ID
GROUP BY Customer_Type;

SELECT Order_ID, Order_Value, Restaurant_Name, Cuisine
FROM orders
INNER JOIN restaurants ON orders.Restaurant_ID = restaurants.Restaurant_ID;

SELECT Cuisine, SUM(Order_Value) AS Total_Revenue
FROM orders
INNER JOIN restaurants ON orders.Restaurant_ID = restaurants.Restaurant_ID
GROUP BY Cuisine
ORDER BY Total_Revenue DESC;

-- ============ 6. Multi-table joins ============
SELECT Customer_Type, Cuisine, SUM(Order_Value) AS Revenue
FROM orders o
JOIN customers c ON o.Customer_ID = c.Customer_ID
JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
GROUP BY Customer_Type, Cuisine;

-- Top 10 restaurants by revenue
SELECT Restaurant_Name, SUM(Order_Value) AS Revenue
FROM orders o
JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
GROUP BY Restaurant_Name
ORDER BY Revenue DESC
LIMIT 10;

-- Revenue from returning customers, by customer city
SELECT c.City, Customer_Type, SUM(Order_Value) AS Revenue
FROM orders o
JOIN customers c ON o.Customer_ID = c.Customer_ID
WHERE Customer_Type = 'Returning'
GROUP BY c.City, Customer_Type
ORDER BY Revenue DESC;

-- Cuisine with the highest average order value
SELECT Cuisine, AVG(Order_Value) AS Average
FROM orders o
JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
GROUP BY Cuisine
ORDER BY Average DESC
LIMIT 1;

-- Average delivery time by cuisine
SELECT Cuisine, AVG(Delivery_Time_Min) AS Average_Delivery_Time
FROM orders o
JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
GROUP BY Cuisine;

-- Top 5 restaurants by delivered orders
SELECT Restaurant_Name, COUNT(*) AS Delivered_Orders
FROM orders o
JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
WHERE Order_Status = 'Delivered'
GROUP BY Restaurant_Name
ORDER BY Delivered_Orders DESC
LIMIT 5;

-- ============ 7. Subqueries ============
SELECT * FROM orders WHERE Order_Value > (SELECT AVG(Order_Value) FROM orders);
SELECT * FROM orders WHERE Order_Value = (SELECT MAX(Order_Value) FROM orders);
SELECT * FROM orders
WHERE Order_Value > (SELECT AVG(Order_Value) FROM orders WHERE City = 'Mumbai');

-- ============ 8. CTE + window function: top 3 restaurants per city ============
WITH restaurant_summary AS (
  SELECT r.City, r.Restaurant_Name, SUM(Order_Value) AS revenue
  FROM orders o
  JOIN restaurants r ON o.Restaurant_ID = r.Restaurant_ID
  GROUP BY r.City, r.Restaurant_Name
),
ranked AS (
  SELECT *,
         RANK() OVER (PARTITION BY City ORDER BY revenue DESC) AS City_Rank
  FROM restaurant_summary
)
SELECT * FROM ranked WHERE City_Rank <= 3;
