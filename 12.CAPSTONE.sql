create table capstone_sales_staging(
order_id INT primary key,
order_date date,
customer_id int,
product_sku varchar(100),
units_sold decimal (12,2),
gros_revenue numeric (12,2),
shipping_city varchar(100));

INSERT INTO capstone_sales_staging(
order_id,
order_date,
customer_id,
product_sku,
units_sold,
gros_revenue,
shipping_city)
values
(1001,'2026-01-15',101,'p001',2,1000,'us'),
(1002,'2026-01-20',102,'p002',4,2000,'canada'),
(1003,'2026-01-17',103,'p003',5,3500,'canada'),
(1004,'2026-01-19',104,'p004',6,4000,'usa'),
(1005,'2026-02-22',105,'p005',9,5200,'us'),
(1006,'2026-03-24',106,'p006',6,3000,'usa'),
(1007,'2026-03-25',107,'p007',8,2500,'canada'),
(1008,'2026-03-26',108,'p008',9,3000,'us');

select * from capstone_sales_staging;

create table capstone_products(
product_sku varchar(100),
product_name varchar (50),
category varchar(50),
unit_cost numeric(12,2));

insert into capstone_products(
product_sku, product_name,category,unit_cost)
values 
('p001','laptop','electronic',35000),
('p002','mobile','electronic',1500),
('p003','chair','furniture',8000),
('p004','table','furniture',5200),
('p005','notebook','stationery',50),
('p006','mouse','electronic',500),
('p007','speaker','electronic',2300),
('p008','tv','electronic',3000);

select * from capstone_products;

select TRIM (UPPER(shipping_city)) as cleaned_city,
            sum(gros_revenue)as total_revenue,
			count(order_id)as total_orders
	from capstone_sales_staging
	group by TRIM (UPPER(shipping_city))
	order by total_revenue desc;

select p.category,p.product_name,
   sum(s.gros_revenue) as total_revenue,
   sum(s.units_sold * p.unit_cost) as total_cost,
   sum(s.gros_revenue)-sum(s.units_sold * p.unit_cost)as net_profit,
   ROUND (
         ( 
		  sum(s.gros_revenue)-
          sum(s.units_sold * p.unit_cost)
		  )/ NULLIF(SUM(s.gros_revenue),0)*100,
		  2 
		 )as profit_margin_percentage
	FROM capstone_sales_staging s 
	INNER JOIN capstone_products p
	ON s.product_sku = p.product_sku
	
	group by p.category, p.product_name
    order by net_profit DESC;


select 
  EXTRACT (year from order_date) as fiscal_year,
    EXTRACT (quarter from order_date) as fiscal_quarter,
	EXTRACT (month from order_date) as fiscal_month,
	sum (gros_revenue) as total_revenue,
	count (order_id) as total_orders
 FROM capstone_sales_staging
 GROUP BY 
       EXTRACT (year from order_date),
	     EXTRACT (quarter from order_date),
		 EXTRACT (month from order_date)
 ORDER BY 
      fiscal_year,
      fiscal_quarter,
	  fiscal_month;
							 
WITH product_sales as(
      select 
	      p.category,
		  p.product_name,
		  sum(s.gros_revenue)as total_revenue
	  from capstone_sales_staging s
	  INNER JOIN capstone_products p
	    ON s.product_sku = p.product_sku
	  group by 
	    p.category,
		  p.product_name
 )
  select 
     category,
	    product_name,
		total_revenue,
  RANK()  OVER(
           PARTITION BY  category
		      ORDER BY total_revenue DESC
			  ) AS category_rank
			  from product_sales
			  order by category, category_rank;

select * from capstone_products;
select * from capstone_sales_staging;
  