create database supermarket;

-- display all transactions
select * from supermarket;

--Find all transactions for "Member" customers
SELECT *FROM supermarket
WHERE Customer_Type = 'Member';

--Show only Invoice ID, Product line, Sales, and Profit (gross income)
SELECT Invoice_ID,Product_line, Sales,gross_income AS Profit
FROM supermarket ;

--Show the first 10 records
SELECT TOP 10 *
FROM supermarket;

--Find all transactions for "Health and beauty" products
SELECT *FROM supermarket
WHERE Product_line= 'Health and beauty';

--Find all transactions for "Member" customers
SELECT *FROM supermarket
WHERE Customer_type = 'Member';

--List transactions sorted by Sales descending
SELECT *FROM supermarket
ORDER BY Sales DESC;

--find the average Unit price of products
SELECT AVG(Unit_price) AS Average_Unit_Price
FROM supermarket;

--Find the transaction with maximum Sales
SELECT Top 1 *
FROM supermarket
ORDER BY Sales DESC;

--Find the transaction with minimum Sales
SELECT Top 1*
FROM  supermarket
ORDER BY Sales ASC;

--Total sales across all transactions
SELECT SUM(Sales) AS Total_Sales
FROM supermarket;

--Count number of transactions per product line
SELECT Product_line, COUNT(*) AS Transaction_Count
FROM supermarket
GROUP BY Product_line;

--Total quantity sold per product line
SELECT Product_line, SUM(Quantity) AS Total_Quantity
FROM supermarket
GROUP BY Product_line;

--Average sales per city
SELECT City, AVG(Sales) AS Average_Sales
FROM supermarket
GROUP BY City;

--Average rating per product line
SELECT Product_line, AVG(Rating) AS Average_Rating
FROM  supermarket
GROUP BY Product_line;


--Find product lines with more than 5 transactions
SELECT Product_line, COUNT(*) AS Transaction_Count
FROM supermarket
GROUP BY Product_line
HAVING COUNT(*) > 5;


--Find transactions with Sales above average
SELECT *
FROM  supermarket
WHERE Sales > (SELECT AVG(Sales) FROM  supermarket);

--Find transactions with Quantity less than 5
SELECT *
FROM supermarket
WHERE Quantity < 5;

--Find transactions with Rating greater than 8
SELECT *
FROM supermarket
WHERE Rating > 8;


--Find transactions after '01-03-2019'
SELECT *
FROM  supermarket
WHERE Date > '2019-03-01';

--Find percentage contribution of each product line to total sales
SELECT 
    Product_line,
    SUM(Sales) AS Product_Sales,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM supermarket), 2) AS Percentage_Contribution
FROM supermarket
GROUP BY Product_line;

--Calculate average profit margin (Profit ÷ Sales) per product line
SELECT 
    Product_line,
    AVG( gross_income/ Sales) AS Average_Profit_Margin
FROM supermarket
GROUP BY Product_line;

--Compare average sales and average rating per customer type
SELECT 
    Customer_type,
    AVG(Sales) AS Average_Sales,
    AVG(Rating) AS Average_Rating
FROM supermarket
GROUP BY Customer_type;















