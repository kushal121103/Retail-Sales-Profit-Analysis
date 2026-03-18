
--1)What is the overall sales and profit of the business?
SELECT 
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstoretable;

--2)Which product category generates the highest revenue?
SELECT 
Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

--3)Which category is most profitable?
SELECT 
Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

--4)Which region contributes the most to sales?
SELECT 
Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

--5)Which region is the most profitable?
SELECT 
Region,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

--6)Which are the top 10 best-selling products?
SELECT 
Product_Name,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

--7)Which products are causing losses?
SELECT 
Product_Name,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 10;

--8)Which customer segment contributes the most revenue?
SELECT 
Segment,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

--9)How do sales change over time (monthly trend)?
SELECT 
date_format(date_parse(Order_Date, '%m/%d/%Y'), '%Y-%m') AS Month,
SUM(Sales) AS Monthly_Sales
FROM superstore
GROUP BY date_format(date_parse(Order_Date, '%m/%d/%Y'), '%Y-%m')
ORDER BY Month;

--10)Do higher discounts lead to lower profits?
SELECT 
Discount,
AVG(Profit) AS Avg_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;

--11)Who are the top customers by revenue?
SELECT 
Customer_Name,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

--12)Which products have high sales but low or negative profit?
SELECT 
Product_Name,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Product_Name
HAVING SUM(Sales) > 10000 AND SUM(Profit) < 0
ORDER BY Total_Sales DESC;