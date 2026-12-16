create table analytical_sales (
transaction_id int primary key,
product_category varchar(30),
units_sold int,
total_revenue decimal(8,2)
);
select * from analytical_sales;
insert into analytical_sales
values
(1, 'Electronics', 2, 1199.98),
(2, 'Apparel', 5, 125.00),
(3, 'Electronics', 1, 45.00),
(4, 'Home Goods', 3, 270.00),
(5, 'Apparel', 1, 45.00),
(6, 'Electronics', 4, 2400.00);
------1) Calculate Global Sales Metrics-----
select
sum(total_revenue) as gross_revenue,
avg(total_revenue) as average_order_value,
count(*) as total_transactions,
MIN(total_revenue) AS cheapest_item,
MAX(total_revenue) AS most_expensive_item
from analytical_sales;
---2) Count Distinct Categories----
select 
count(distinct product_category) as unique_categories
from analytical_sales;
---3)Segment Revenue Using group by----
select
product_category,
sum(total_revenue) as category_revenue,
sum(units_sold) as total_units
from analytical_sales
group by product_category;
-----4)ranking categories by revenue----
select
product_category,
sum(total_revenue) as highest_revenue 
from analytical_sales
group by product_category
order by highest_revenue asc;
----5)filtering individual records using where-----
select * from analytical_sales
where units_sold> 1;

-------6) Filtering aggregated results using having----
select product_category,
sum(total_revenue)as gross_revenue
from analytical_sales
group by product_category
having sum(total_revenue)<300
order by gross_revenue desc;
----7)combing where,group by, and having---
select
product_category,
sum(total_revenue)as filtered_category_revenue
from analytical_sales
where units_sold>1
group by  product_category
having  SUM(total_revenue)>250;
-----8) SQL Logical Execution  order----
select product_category,
sum(total_revenue)as filtered_category_revenue
from analytical_sales
where units_sold>1
group by product_category
having sum (total_revenue)>250
order by filtered_category_revenue desc
limit 2;
----Correcting an aggregation error
select product_category,
sum(total_revenue)as category_revenue
from analytical_sales
group by product_category;