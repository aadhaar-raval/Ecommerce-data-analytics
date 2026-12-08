USE Ecommerce_Analysis;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
USE Ecommerce_Analysis;
GO

SELECT TOP 10 *
FROM dbo.ecommerce_data;
SELECT COUNT(*) AS Total_Records
FROM dbo.ecommerce_data;

USE Ecommerce_Analysis;
GO

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ecommerce_data'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Sales) AS Average_Sales
FROM dbo.ecommerce_data;

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

USE Ecommerce_Analysis;
GO

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY Order_Status
ORDER BY Total_Orders DESC;


USE Ecommerce_Analysis;
GO
SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Sales) AS Monthly_Sales
FROM dbo.ecommerce_data
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Order_Year,
    Order_Month;

    SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Profit) AS Monthly_Profit
FROM dbo.ecommerce_data
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Order_Year,
    Order_Month;

    SELECT
    Category,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    Category,
    Sub_Category,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY
    Category,
    Sub_Category
ORDER BY
    Total_Sales DESC;

    USE Ecommerce_Analysis;
GO

SELECT TOP 10
    Product_ID,
    Product_Name,
    Category,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY
    Product_ID,
    Product_Name,
    Category
ORDER BY
    Total_Sales DESC;

    USE Ecommerce_Analysis;
GO

SELECT TOP 10
    Product_ID,
    Product_Name,
    Category,
    COUNT(*) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY
    Product_ID,
    Product_Name,
    Category
ORDER BY
    Total_Sales ASC;

    SELECT
    Payment_Mode,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY Payment_Mode
ORDER BY Total_Sales DESC;

USE Ecommerce_Analysis;
GO

SELECT TOP 10
    City_clean,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY City_clean
ORDER BY Total_Sales DESC;

SELECT
    State,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.ecommerce_data
GROUP BY State
ORDER BY Total_Sales DESC;