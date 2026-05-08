-- Query 1: Total Revenue Lost to Returns
SELECT SUM(Quantity * UnitPrice) AS Revenue_Lost
FROM data
WHERE Quantity < 0

-- Query 2: Top 10 Most Returned Products
SELECT Description, SUM(Quantity) AS Total_Returned
FROM data
WHERE Quantity < 0
GROUP BY Description
ORDER BY Total_Returned
LIMIT 10

-- Query 3: Orders by Country
SELECT Country, COUNT(*) AS Total_Orders
FROM data
WHERE Quantity > 0
GROUP BY Country
ORDER BY Total_Orders DESC
LIMIT 10

-- Query 4: Monthly Revenue Trend
SELECT SUBSTR(InvoiceDate, 1, 7) AS Month,
SUM(Quantity * UnitPrice) AS Monthly_Revenue
FROM data
WHERE Quantity > 0
GROUP BY Month
ORDER BY Month

-- Query 5: Missing Customer IDs
SELECT COUNT(*) AS Missing_CustomerIDs
FROM data
WHERE CustomerID = ''