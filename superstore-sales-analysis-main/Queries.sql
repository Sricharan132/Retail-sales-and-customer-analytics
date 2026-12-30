-- Query 1 	Total Sales, Total Profit, Total Quantity, Average Discount, Total Number of Customers
Select  sum(sales) as  total_sales,  sum(profit) as total_profit,  sum(quantity) as  total_quantity, count(distinct customerId) as  total_customers,
avg(discount) as  average_discount  from sales_analysis

-- Query 2 	Top 10 products by profit
Select  productName,  max(category) as category,  sum(profit) as total_profit  
from sales_analysis
group by productName
order by total_profit desc
limit  10

-- Query 3 	Top profit giving categories
Select category,  sum(profit) as total_profit
from  sales_analysis
group by category
order by total_profit  desc

-- Query 4  Total sales by region
select state, sum(sales) as totalSales 
from sales_analysis
group by state
order by totalSales desc

-- Query 5  Products that have high sales low profit and high discount
WITH stats AS (
    SELECT
        AVG(sales) AS avg_sales,
        STDDEV(sales) AS sd_sales,
        AVG(profit) AS avg_profit,
        STDDEV(profit) AS sd_profit,
        AVG(discount) AS avg_discount,
        STDDEV(discount) AS sd_discount
    FROM sales_analysis
),
product_summary AS (
    SELECT
        productName,
        category,
        subcategory,
        SUM(Sales) AS total_sales,
        SUM(Profit) AS total_profit,
        AVG(Discount) AS avg_discount_per_product
    FROM sales_analysis
    GROUP BY productName, category, subcategory
)
SELECT
    ps.productName,
    ps.Category,
    ps.subcategory,
    ps.total_sales,
    ps.total_profit,
    ps.avg_discount_per_product
FROM product_summary ps
CROSS JOIN stats s
WHERE ps.total_sales > (s.avg_sales + s.sd_sales)           
  AND ps.total_profit < (s.avg_profit - s.sd_profit)        
  AND ps.avg_discount_per_product > (s.avg_discount + s.sd_discount)  
ORDER BY ps.total_sales DESC;

-- Query 6  Discount Impact on Profit
SELECT Discount, AVG(Profit) AS AvgProfit
FROM sales_analysis
GROUP BY Discount
ORDER BY Discount

-- Query 7  Top 10 revenue generating products
select productName, max(category) as category, sum(sales) as total_sales
from sales_analysis
group by productName
order by total_sales desc
limit 10

-- Query 8  Top revenue generating categories
select category , sum(sales) as total_sales
from sales_analysis
group by category
order by total_sales desc

-- Query 9 Sales by segment
select  segment, sum(sales) as totalSales 
from  sales_analysis
group by  segment
order by  totalSales  desc

-- Query 10  Monthly Sales trend
select  date_format(orderDate, '%Y-%m') as month, sum(sales) as  totalSales 
from  sales_analysis
group by  month
order by  month

-- Query 11 Best customer by total purchase
select  customerName,  sum(sales)  as  totalSpent 
from  sales_analysis
group by  customerName
order by  totalSpent desc
limit  10

-- Query 12  Best Shipping Mode
SELECT ShipMode, COUNT(*) AS Shipments, AVG(DATEDIFF(ShipDate, OrderDate)) AS ShippingTime
FROM sales_analysis
GROUP BY ShipMode