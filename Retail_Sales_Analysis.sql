-- Retail Sales Analysis SQL Project
-- Source: Retail_Sales_SQL_Project.docx and its embedded SQL screenshots.
-- Environment: SQLBoy Playground (SQLite)
-- Table: retail_sales_sqlboy_fixed
-- Analyses 1-18: transcribed from screenshots in the report;
-- Analyses 19-45: extracted from the report text.
-- Review each query against the original screenshot before production use.

------------------------------------------------------------------------------
-- Analysis 1: Sales by Region
------------------------------------------------------------------------------
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 2: Sales by Product Category
------------------------------------------------------------------------------
SELECT
    category,
    SUM(sales) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY category
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 3: Profit by Region
------------------------------------------------------------------------------
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 4: Profit by Product Category
------------------------------------------------------------------------------
SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM retail_sales_sqlboy_fixed
GROUP BY Category
ORDER BY Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 5: Top 10 Products by Sales
------------------------------------------------------------------------------
SELECT
    Product,
    SUM(Sales) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 10;

------------------------------------------------------------------------------
-- Analysis 6: Top 10 Products by Profit
------------------------------------------------------------------------------
SELECT
    Product,
    SUM(Profit) AS Total_Profit
FROM retail_sales_sqlboy_fixed
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 10;

------------------------------------------------------------------------------
-- Analysis 7: Sales by Customer Type
------------------------------------------------------------------------------
SELECT
    Customer_Type,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(Order_ID) AS Total_Orders
FROM retail_sales_sqlboy_fixed
GROUP BY Customer_Type
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 8: Payment Mode Analysis
------------------------------------------------------------------------------
SELECT
    Payment_Mode,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY Payment_Mode
ORDER BY Total_Orders DESC;

------------------------------------------------------------------------------
-- Analysis 9: Monthly Sales Trend
------------------------------------------------------------------------------
SELECT
    strftime('%Y-%m', Order_Date) AS Sales_Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY Sales_Month
ORDER BY Sales_Month;

------------------------------------------------------------------------------
-- Analysis 10: Overall Sales and Profit Performance
------------------------------------------------------------------------------
SELECT
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Sales), 2) AS Average_Order_Value
FROM retail_sales_sqlboy_fixed;

------------------------------------------------------------------------------
-- Analysis 11: Overall Profit Margin
------------------------------------------------------------------------------
SELECT
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed;

------------------------------------------------------------------------------
-- Analysis 12: Regional Profit Margin
------------------------------------------------------------------------------
SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Profit_Margin DESC;

------------------------------------------------------------------------------
-- Analysis 13: Sales and Profit by Customer Type
------------------------------------------------------------------------------
SELECT
    Customer_Type,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales_sqlboy_fixed
GROUP BY Customer_Type
ORDER BY Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 14: Average Order Value by Customer Type
------------------------------------------------------------------------------
SELECT
    Customer_Type,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Order_Value
FROM retail_sales_sqlboy_fixed
GROUP BY Customer_Type
ORDER BY Average_Order_Value DESC;

------------------------------------------------------------------------------
-- Analysis 15: Total Orders and Sales by Region
------------------------------------------------------------------------------
SELECT
    Region,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Total_Orders DESC;

------------------------------------------------------------------------------
-- Analysis 16: Average Order Value by Region
------------------------------------------------------------------------------
SELECT
    Region,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Order_Value
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Average_Order_Value DESC;

------------------------------------------------------------------------------
-- Analysis 17: Profit Margin by Customer Type
------------------------------------------------------------------------------
SELECT
    Customer_Type,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) * 100.0 / SUM(Sales), 2
    ) AS Profit_Margin
FROM retail_sales_sqlboy_fixed
GROUP BY Customer_Type
ORDER BY Profit_Margin DESC;

------------------------------------------------------------------------------
-- Analysis 18: Regional Sales Contribution
------------------------------------------------------------------------------
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales)
         FROM retail_sales_sqlboy_fixed),
        2
    ) AS Sales_Contribution_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY Region
ORDER BY Sales_Contribution_Percentage DESC;

------------------------------------------------------------------------------
-- Analysis 19: Category-wise Profit Margin Analysis
------------------------------------------------------------------------------
SELECT
category,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
(SUM(profit) / SUM(sales)) * 100,
2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY category
ORDER BY Profit_Margin_Percentage DESC;

------------------------------------------------------------------------------
-- Analysis 20: Category Data Quality Investigation
------------------------------------------------------------------------------
SELECT
category,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit
FROM retail_sales_sqlboy_fixed
GROUP BY category;

------------------------------------------------------------------------------
-- Analysis 21: Category Standardisation and Performance Validation
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(category)) AS Standardised_Category,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) / SUM(sales) * 100, 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(category))
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 22: Overall Business Performance Summary
------------------------------------------------------------------------------
SELECT
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(AVG(profit), 2) AS Average_Profit_Per_Order,
ROUND(
SUM(profit) / SUM(sales) * 100, 2
) AS Overall_Profit_Margin
FROM retail_sales_sqlboy_fixed;

------------------------------------------------------------------------------
-- Analysis 23: Regional Business Performance Comparison
------------------------------------------------------------------------------
SELECT
region,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) / SUM(sales) * 100, 2
) AS Profit_Margin
FROM retail_sales_sqlboy_fixed
GROUP BY region
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 24: Regional Standardisation and Performance Validation
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) / SUM(sales) * 100, 2
) AS Profit_Margin
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(region))
ORDER BY Total_Sales DESC;

------------------------------------------------------------------------------
-- Analysis 25: Regional Sales Contribution Percentage
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(
SUM(sales) * 100 /
(SELECT SUM(sales)
FROM retail_sales_sqlboy_fixed),
2
) AS Sales_Contribution_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(region))
ORDER BY Sales_Contribution_Percentage DESC;

------------------------------------------------------------------------------
-- Analysis 26: Regional Profit Contribution Percentage
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
(SELECT SUM(profit)
FROM retail_sales_sqlboy_fixed),
2
) AS Profit_Contribution_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(region))
ORDER BY Profit_Contribution_Percentage DESC;

------------------------------------------------------------------------------
-- Analysis 27: Regional Sales vs Profit Contribution Comparison
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
ROUND(
SUM(sales) * 100 /
(SELECT SUM(sales)
FROM retail_sales_sqlboy_fixed), 2
) AS Sales_Contribution_Percentage,
ROUND(
SUM(profit) * 100 /
(SELECT SUM(profit)
FROM retail_sales_sqlboy_fixed), 2
) AS Profit_Contribution_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(region))
ORDER BY Profit_Contribution_Percentage DESC;

------------------------------------------------------------------------------
-- Analysis 28: Customer Type-wise Sales and Profit Performance
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(customer_type)) AS Standardised_Customer_Type,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(
SUM(profit) * 100 / NULLIF(SUM(sales), 0),
2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(customer_type))
ORDER BY Total_Sales DESC;
4. Results;

------------------------------------------------------------------------------
-- Analysis 29: Missing Customer Type Investigation
------------------------------------------------------------------------------
SELECT
order_id,
region,
category,
product,
sales,
profit,
payment_mode,
customer_type
FROM retail_sales_sqlboy_fixed
WHERE customer_type IS NULL
OR TRIM(customer_type) = '';
4. Investigation Result
Customer Type: Missing
5. Key Findings
One record contains missing customer type information.
The missing record belongs to order ORD-0091.
Other order details, including region, category, product, sales, profit, and payment mode, are available.
The available information does not confirm whether the customer is new or existing.
6. Data Quality Decision
The original missing value will remain unchanged. It will be classified as Missing during reporting rather than assigning an assumed customer type.
7. Conclusion
The investigation successfully identified one order with missing customer type information. This issue has been documented for data-quality reporting.;

------------------------------------------------------------------------------
-- Analysis 30: Payment Mode-wise Sales and Profit Performance
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(payment_mode)) AS Standardised_Payment_Mode,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(
SUM(profit) * 100 / NULLIF(SUM(sales), 0),
2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(payment_mode))
ORDER BY Total_Sales DESC;
4. Results;

------------------------------------------------------------------------------
-- Analysis 31: Missing Payment Mode Investigation
------------------------------------------------------------------------------
SELECT
order_id,
region,
category,
product,
sales,
profit,
customer_type,
payment_mode
FROM retail_sales_sqlboy_fixed
WHERE payment_mode IS NULL
OR TRIM(payment_mode) = '';
4. Investigation Result
Payment Mode: Missing
5. Key Findings
One order has missing payment-mode information.
The affected order is ORD-0064.
The order generated sales of ₹6,082.91.
The order recorded a loss of ₹307.27.
The customer type is Existing.
6. Data Quality Decision
The missing payment mode will remain unchanged in the original dataset. No payment method will be assumed or assigned without supporting information.
7. Conclusion
The investigation identified one record with missing payment-mode information. This record also has negative profit and should be considered in data-quality reporting.;

------------------------------------------------------------------------------
-- Analysis 32: Product-wise Sales and Profit Performance
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(
SUM(profit) * 100 / NULLIF(SUM(sales), 0),
2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Total_Sales DESC;
4. Key Results;

------------------------------------------------------------------------------
-- Analysis 33: Product-wise Sales vs Profit Contribution
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
ROUND(
SUM(sales) * 100 /
(SELECT SUM(sales)
FROM retail_sales_sqlboy_fixed), 2
) AS Sales_Contribution_Percentage,
ROUND(
SUM(profit) * 100 /
(SELECT SUM(profit)
FROM retail_sales_sqlboy_fixed), 2
) AS Profit_Contribution_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Profit_Contribution_Percentage DESC;
4. Key Results;

------------------------------------------------------------------------------
-- Analysis 34: Product-wise Profit Contribution Gap
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
ROUND(
SUM(sales) * 100 /
(SELECT SUM(sales)
FROM retail_sales_sqlboy_fixed), 2
) AS Sales_Contribution_Percentage,
ROUND(
SUM(profit) * 100 /
(SELECT SUM(profit)
FROM retail_sales_sqlboy_fixed), 2
) AS Profit_Contribution_Percentage,
ROUND(
(
SUM(profit) * 100 /
(SELECT SUM(profit)
FROM retail_sales_sqlboy_fixed)
)
-
(
SUM(sales) * 100 /
(SELECT SUM(sales)
FROM retail_sales_sqlboy_fixed)
), 2
) AS Contribution_Gap
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Contribution_Gap DESC;
4. Key Results;

------------------------------------------------------------------------------
-- Analysis 35: Top 5 Products by Total Profit
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Total_Profit DESC
LIMIT 5;
4. Results;

------------------------------------------------------------------------------
-- Analysis 36 – Bottom 5 Products by Total Profit
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Total_Profit ASC
LIMIT 5;

------------------------------------------------------------------------------
-- Analysis 37: Top 5 Products by Profit Margin
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Profit_Margin_Percentage DESC
LIMIT 5;

------------------------------------------------------------------------------
-- Analysis 38: Bottom 5 Products by Profit Margin
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(product))
ORDER BY Profit_Margin_Percentage ASC
LIMIT 5;

------------------------------------------------------------------------------
-- Analysis 39: Category-wise Top 3 Products by Profit
------------------------------------------------------------------------------
WITH Product_Category AS (
SELECT
UPPER(TRIM(category)) AS Standardised_Category,
UPPER(TRIM(product)) AS Standardised_Product,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY
UPPER(TRIM(category)),
UPPER(TRIM(product))
),
Ranked_Products AS (
SELECT *,
ROW_NUMBER() OVER (
PARTITION BY Standardised_Category
ORDER BY Total_Profit DESC
) AS Product_Rank
FROM Product_Category
)
SELECT
Standardised_Category,
Standardised_Product,
Total_Sales,
Total_Profit,
Profit_Margin_Percentage,
Product_Rank
FROM Ranked_Products
WHERE Product_Rank <= 3
ORDER BY Standardised_Category, Product_Rank;

------------------------------------------------------------------------------
-- Analysis 40: Region-wise Top 3 Products by Profit
------------------------------------------------------------------------------
WITH Regional_Products AS (
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY
UPPER(TRIM(region)),
UPPER(TRIM(product))
),
Ranked_Products AS (
SELECT *,
ROW_NUMBER() OVER (
PARTITION BY Standardised_Region
ORDER BY Total_Profit DESC
) AS Product_Rank
FROM Regional_Products
)
SELECT *
FROM Ranked_Products
WHERE Product_Rank <= 3
ORDER BY Standardised_Region, Product_Rank;

------------------------------------------------------------------------------
-- Analysis 41: Customer Segment and Product Performance
------------------------------------------------------------------------------
WITH Customer_Product AS (
SELECT
CASE
WHEN customer_type IS NULL
OR TRIM(customer_type) = ''
THEN 'MISSING'
ELSE UPPER(TRIM(customer_type))
END AS Standardised_Customer_Type,
UPPER(TRIM(product)) AS Standardised_Product,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY
CASE
WHEN customer_type IS NULL
OR TRIM(customer_type) = ''
THEN 'MISSING'
ELSE UPPER(TRIM(customer_type))
END,
UPPER(TRIM(product))
)
SELECT *
FROM Customer_Product
ORDER BY Standardised_Customer_Type, Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 42: Regional Business Performance Analysis
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(region)) AS Standardised_Region,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(region))
ORDER BY Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 43: Category-wise Business Performance Analysis
------------------------------------------------------------------------------
SELECT
UPPER(TRIM(category)) AS Standardised_Category,
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(
SUM(profit) * 100 /
NULLIF(SUM(sales), 0), 2
) AS Profit_Margin_Percentage
FROM retail_sales_sqlboy_fixed
GROUP BY UPPER(TRIM(category))
ORDER BY Total_Profit DESC;

------------------------------------------------------------------------------
-- Analysis 44: Final Data Validation
------------------------------------------------------------------------------
SELECT
COUNT(*) AS Total_Rows,
COUNT(DISTINCT order_id) AS Unique_Order_IDs,
COUNT(*) - COUNT(DISTINCT order_id) AS Duplicate_Order_ID_Count,
SUM(CASE
WHEN sales IS NULL THEN 1 ELSE 0
END) AS Missing_Sales,
SUM(CASE
WHEN profit IS NULL THEN 1 ELSE 0
END) AS Missing_Profit,
SUM(CASE
WHEN region IS NULL OR TRIM(region) = ''
THEN 1 ELSE 0
END) AS Missing_Region,
SUM(CASE
WHEN product IS NULL OR TRIM(product) = ''
THEN 1 ELSE 0
END) AS Missing_Product
FROM retail_sales_sqlboy_fixed;

------------------------------------------------------------------------------
-- Analysis 45: Overall Business Performance Summary
------------------------------------------------------------------------------
SELECT
COUNT(*) AS Total_Orders,
ROUND(SUM(sales), 2) AS Total_Sales,
ROUND(SUM(profit), 2) AS Total_Profit,
ROUND(AVG(sales), 2) AS Average_Order_Value,
ROUND(AVG(profit), 2) AS Average_Profit_Per_Order,
ROUND(
SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
2
) AS Overall_Profit_Margin
FROM retail_sales_sqlboy_fixed;
