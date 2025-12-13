create database zepto_project;
use zepto_project;
create table zepto(
serial_id Serial Primary key,
category varchar(120),
name varchar (120) not null,
mrp numeric (8,2),
discountprice numeric (5,2),
availableQuantity numeric (2),
discounteddSellingPrice numeric(5,2),
weightGms integer,
OutOfstock boolean,
quantiy integer);
#--data exploration
#count of rows

use zepto_project;
RENAME TABLE zepto_project.`zepto database`
TO zepto_project.zepto_products;
select count(*)from zepto_products;

#sample data
select  * from zepto_products
limit 10;
select * from zepto_products
where name is null 
or category is null
or mrp is null
or discountPercent is null
or availableQuantity is null
or discountedSellingPrice is null
or weightinGms is null
or outOfStock is null
or quantity is null;
#different product categories
select distinct category         # distinct for unique values
from zepto_products
order by category;


#products in stock or out of stock
alter table zepto_products
add serial_id int auto_increment primary key;         # adding columns
select outOfstock, count(serial_id)
from zepto_products
group by outOfStock;

##product names present multile times 
select name, count(serial_id) as 'no of stock names'
from zepto_products
group by name
having count(serial_id) >  1
order by count(serial_id) desc;

##data cleaning
## products price might be 0
select * from zepto_products
where mrp = 0 or discountedSellingPrice = 0;

set sql_safe_updates =0;
delete from zepto_products
where mrp = 0;

##convert paisa into rupees
update zepto_products
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp from zepto_products;


#Q1 find the top 10 best value products based on discount percentage
select distinct name, mrp, discountPercent 
from zepto_products
order by discountPercent desc
limit 10;

#what are the products with high mrp but out of stock
select distinct name, mrp
from zepto_products 
where outOfStock = False and mrp > 1000
order by mrp desc;


# calculate estimated for each category
select category,
sum(discountedSellingPrice * availableQuantity) as total_revenue
from zepto_products
group by category 
order by total_revenue desc;


#find all products where mrp is greater that rupees 500 and dicount is less than 10%
select  name, mrp from (select  name, mrp, discountPercent from zepto_products
where discountPercent < 10 and mrp > 500) as T
order by mrp desc, discountPercent desc
limit 1000;

#identify the top 5 categories offering the highest average discount percentage
select category, 
round(avg(discountPercent),2) as avg_discount
from zepto_products
group by category
order by avg_discount desc
limit 5;


#find the price per gram for products above 100g and sort by best value
select distinct name, weightInGms, discountedSellingPrice,
round(discountedSellingPrice /weightInGms, 2) as pricepergrams
from zepto_products
where weightIngms >= 100
order by pricepergrams desc;

#group the products into categories like low, medium, bulk
select distinct name, weightInGms, 
case when weightInGms < 1000 then 'low'
when weightIngms < 5000 then 'medium'
else 'bulk'
end as weight_category
from zepto_products;


#what is the total inventory weight per category
select category,
sum(weightInGms * availableQuantity) as total_weight
from zepto_products
group by category 
order by total_weight;







