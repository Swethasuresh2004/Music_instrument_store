use dummy;
select * from music_instrument_store;

#Display all records
Select * from music_instrument_store;

#Find the total number of orders and no of delivered orders
Select count(*) as total_orders 
from music_instrument_store;

Select count(*) as delivered_address
from music_instrument_store
Where order_status = "delivered";

#Find customer whose age is greater than 30
select distinct first_name,country_customer,age
from music_instrument_store
Where age>30
order by age asc;

#find number of orders by each membership tier
Select distinct membership_tier
from music_instrument_store;

#Find total quantity sold for each instrument and each brand?
Select
	instrument_name, brand_name,
	SUM(quantity) as total_quantity_sold
From music_instrument_store
group by instrument_name,brand_name
order by total_quantity_sold DESC;

#Find the number of orders for each customer country?
Select country_customer, COUNT(*) as total_orders
From music_instrument_store
group by country_customer
order by total_orders DESC; 

#Find the average customer review rating for each instrument?
Select instrument_name,
	avg (avg_customer_review_rating) as average_rating
    From music_instrument_store
    group by instrument_name
order by average_rating DESC; 

#Find the top 5 instruments based on total quantity sold?
SELECT instrument_name,
       SUM(quantity) AS total_quantity
FROM music_instrument_store
GROUP BY instrument_name
ORDER BY total_quantity DESC;

#Find membership tiers having more than 10 orders?
SELECT membership_tier,
       COUNT(*) AS total_orders
FROM music_instrument_store
GROUP BY membership_tier
HAVING COUNT(*) > 10;

#Find instruments whose average rating is greater than the overall average rating?
SELECT instrument_name,
       AVG(avg_customer_review_rating) AS average_rating
FROM music_instrument_store
GROUP BY instrument_name
HAVING AVG(avg_customer_review_rating) >
       (SELECT AVG(avg_customer_review_rating)
        FROM music_instrument_store);

	





