# total sales by market
SELECT Market,
       SUM(Sales) AS Total_Sales
FROM supply_chain
GROUP BY Market
ORDER BY Total_Sales DESC;

# Most profitable markets
SELECT Market,
       SUM("Order Profit Per Order") AS Total_Profit
FROM supply_chain
GROUP BY Market
ORDER BY Total_Profit DESC;
PRAGMA table_info(supply_chain);

# Delay Shipment Analysis
SELECT [Delivery Status],
       COUNT(*) AS Total_Orders
FROM supply_chain
GROUP BY [Delivery Status]
ORDER BY Total_Orders DESC;


# Top 10 Customers by revenue
SELECT [Customer Fname],
       [Customer Lname],
       SUM(Sales) AS Revenue
FROM supply_chain
GROUP BY [Customer Fname], [Customer Lname]
ORDER BY Revenue DESC
LIMIT 10;


# top selling Category 
SELECT [Category Name],
       SUM(Sales) AS Total_Sales
FROM supply_chain
GROUP BY [Category Name]
ORDER BY Total_Sales DESC;


#Shipping Mode Performance
SELECT [Shipping Mode],
       COUNT(*) AS Total_Orders
FROM supply_chain
GROUP BY [Shipping Mode]
ORDER BY Total_Orders DESC;