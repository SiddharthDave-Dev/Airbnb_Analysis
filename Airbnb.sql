#4. Airbnb – Hospitality Intelligence Hub




#1. Import Data from both the .CSV files to create tables, Listings and Booking Details.



create database Airbnb_Database;

use Airbnb_Database;



alter table Listings modify column name varchar(225);


select * from Listings l;
select * from Booking_Details bd;









#2. Q2 Write a query to show names from Listings table

select * from Listings l;
select * from Booking_Details bd;

select name
from Listings;










#3. Write a query to fetch total listings from the listings table

select * from Listings l;
select * from Booking_Details bd;


select count(*) total_data
from Listings;









#4. Write a query to fetch total listing_id from the booking_details table

select * from Listings l;
select * from Booking_Details bd;


select count(listing_id) total_listing_id
from Booking_Details;









#5. Write a query to fetch host ids from listings table

select * from Listings l;
select * from Booking_Details bd;



select host_id
from Listings;







#6. Write a query to fetch all unique host name from listings table


select * from Listings l;
select * from Booking_Details bd;


select distinct host_name
from Listings;







#7. Write a query to show all unique neighbourhood_group from listings table


select * from Listings l;
select * from Booking_Details bd;


select distinct neighbourhood_group
from Listings;







#8. Write a query to show all unique neighbourhood from listings table

select * from Listings l;
select * from Booking_Details bd;


select distinct neighbourhood
from Listings;








#9. Write a query to fetch unique room_type from listings tables

select * from Listings l;
select * from Booking_Details bd;


select distinct room_type
from Listings;








#10. Write a query to show all values of Brooklyn & Manhattan from listings tables


select * from Listings l;
select * from Booking_Details bd;


select *
from Listings
where neighbourhood_group in ('Brooklyn', 'Manhattan');







#11. Write a query to show maximum price from booking_details table


select * from Listings l;
select * from Booking_Details bd;

select max(price) Max_Price
from Booking_Details;








#12. Write a query to show minimum price fron booking_details table

select * from Listings l;
select * from Booking_Details bd;


select min(price) Min_Price
from Booking_Details;








#13. Write a query to show average price from booking_details table

select * from Listings l;
select * from Booking_Details bd;



select round(avg(price), 2) as Average_Price
from Booking_Details;







#14. Write a query to show minimum value of minimum_nights from booking_details table

select * from Listings l;
select * from Booking_Details bd;


select min(minimum_nights) Min_minimum_nights
from Booking_Details;








#15. Write a query to show maximum value of minimum_nights from booking_details table


select * from Listings l;
select * from Booking_Details bd;


select max(minimum_nights) Max_minimum_nights
from Booking_Details;







#16. Write a query to show average availability_365 

select * from Listings l;
select * from Booking_Details bd;

select round(avg(availability_365), 2) Avg_availability_365
from Booking_Details;









#17. Write a query to show id , availability_365 and all availability_365 values greater than 300

select * from Listings l;
select * from Booking_Details bd;


select listing_id,
	   availability_365
from Booking_Details
where availability_365 > 300;








#18. Write a query to show count of id where price is in between 300 to 400


select * from Listings l;
select * from Booking_Details bd;

select count(listing_id) total_id
from Booking_Details
where price between 300 and 400;








#19. Write a query to show count of id where minimum_nights spend is less than 5


select * from Listings l;
select * from Booking_Details bd;


select count(listing_id) total_id
from Booking_Details
where minimum_nights < 5;







#20. Write a query to show count where minimum_nights spend is greater than 100

select * from Listings l;
select * from Booking_Details bd;



select count(*) total_Data
from Booking_Details
where minimum_nights > 100;








#21. Write a query to show all data of listings & booking_details

select * from Listings l;
select * from Booking_Details bd;



select *
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id;







#22. Write a query to show host name and price 

select * from Listings l;
select * from Booking_Details bd;


select l.host_name,
	   bd.price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id;








#23. Write a query to show room_type and price

select * from Listings l;
select * from Booking_Details bd;


select l.room_type,
	   bd.price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id;








#24. Write a query to show neighbourhood_group & minimum_nights spend

select * from Listings l;
select * from Booking_Details bd;

select l.neighbourhood_group ,
	   bd.minimum_nights
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id;









#25. Write a query to show neighbourhood & availability_365

select * from Listings l;
select * from Booking_Details bd;

select l.neighbourhood ,
	   bd.availability_365
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id;









#26. Write a query to show total price by neighbourhood_group

select * from Listings l;
select * from Booking_Details bd;


select l.neighbourhood_group ,
	   sum(bd.price) total_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.neighbourhood_group;








#27. Write a query to show maximum price by neighbourhood_group


select * from Listings l;
select * from Booking_Details bd;


select l.neighbourhood_group ,
	   max(bd.price) max_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.neighbourhood_group;







#28. Write a query to show maximum night spend by neighbourhood_group


select * from Listings l;
select * from Booking_Details bd;


select l.neighbourhood_group ,
	   max(bd.minimum_nights) max_minimum_nights
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.neighbourhood_group;







#29. Write a query to show maximum reviews_per_month spend by neighbourhood


select * from Listings l;
select * from Booking_Details bd;

select l.neighbourhood ,
	   max(bd.reviews_per_month) max_reviews_per_month
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.neighbourhood;








#30. Write a query to show maximum price by room type

select * from Listings l;
select * from Booking_Details bd;


select l.room_type ,
	   max(bd.price) max_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.room_type;








#31. Write a query to show average number_of_reviews by room_type

select * from Listings l;
select * from Booking_Details bd;


select l.room_type ,
	   avg(bd.number_of_reviews) avg_number_of_reviews
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.room_type;








#32. Write a query to show average price by room type

select * from Listings l;
select * from Booking_Details bd;


select l.room_type ,
	   avg(bd.price) avg_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.room_type;









#33. Write a query to show average night spend by room type

select * from Listings l;
select * from Booking_Details bd;



select l.room_type ,
	   avg(bd.price) avg_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.room_type;








#34. Write a query to show average price by room type but average price is less than 100

select * from Listings l;
select * from Booking_Details bd;


select l.room_type ,
	   avg(bd.price) avg_price
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.room_type
having avg_price < 100;








#35. Write a query to show average night by neighbourhood and average_nights is greater than 5

select * from Listings l;
select * from Booking_Details bd;

select l.neighbourhood ,
	   avg(bd.minimum_nights) avg_minimum_nights
from Listings l 
inner join Booking_Details bd
	on l.id = bd.listing_id
group by l.neighbourhood
having avg_minimum_nights > 5;









#36. Write a query to show all data from listings where price is greater than 200 using sub-query.

select * from Listings l;
select * from Booking_Details bd;


SELECT l.*
from Listings l
where l.id in (
	select bd.listing_id 
	from Booking_Details bd
	where bd.price > 200
);








#37. Write a query to show all values from booking_details table where host id is 314941 using sub-query.


select * from Listings l;
select * from Booking_Details bd;


SELECT bd.*
from Booking_Details bd
where bd.listing_id in (
	select l.id 
	from Listings l
	where l.host_id = 314941
);







#38. Find all pairs of id having the same host id, each pair coming once only.

select * from Listings l;
select * from Booking_Details bd;


SELECT 
    l1.id AS listing_id_1,
    l2.id AS listing_id_2,
    l1.host_id
FROM Listings l1
JOIN Listings l2
    ON l1.host_id = l2.host_id
   AND l1.id < l2.id;









#39. Write an sql query to show fetch all records that have the term cozy in name

select * from Listings l;
select * from Booking_Details bd;

select *
from Listings
where name like "%cozy%";









#40. Write an sql query to show price, host id, neighbourhood_group of manhattan neighbourhood_group

select * from Listings l;
select * from Booking_Details bd;


select l.host_id,
	   l.neighbourhood_group,
	   bd.price
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
where l.neighbourhood_group = 'manhattan';








#41. Write a query to show id , host name, neighbourhood and price but only for Upper West Side & Williamsburg neighbourhood, also make sure price is greater than 100

select * from Listings l;
select * from Booking_Details bd;


select l.id,
	   l.host_id,
	   l.host_name,
	   l.neighbourhood,
	   bd.price
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
where l.neighbourhood in ('Upper West Side', 'Williamsburg') and bd.price > 100;








#42. Write a query to show id , host name, neighbourhood and price for host name Elise and neighbourhood is Bedford-Stuyvesant


select * from Listings l;
select * from Booking_Details bd;


select l.id,
	   l.host_id,
	   l.host_name,
	   l.neighbourhood,
	   bd.price
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
where l.neighbourhood = 'Bedford-Stuyvesant' and l.host_name = 'Elise';






#43. Write a query to show host_name, availability_365,minimum_nights only for 100+ availability_365 and minimum_nights


select * from Listings l;
select * from Booking_Details bd;

select l.id,
	   l.host_id,
	   l.host_name,
	   bd.availability_365,
	   bd.minimum_nights
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
where bd.availability_365 >= 100 and bd.minimum_nights >= 100;








#44. Write a query to show to fetch id , host_name , number_of_reviews, and reviews_per_month but show only that records where number of reviews are 500+ 
#    and review per month is 5+

select * from Listings l;
select * from Booking_Details bd;


select l.id,
	   l.host_id,
	   l.host_name,
	   bd.number_of_reviews,
	   bd.reviews_per_month
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
where bd.number_of_reviews >= 500 and bd.reviews_per_month >= 5;








#45. Write a query to show neighbourhood_group which have most total number of review 


select * from Listings l;
select * from Booking_Details bd;


select l.neighbourhood_group,
	   sum(bd.number_of_reviews) as total_number_of_review
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
group by l.neighbourhood_group
order by total_number_of_review desc
limit 1;








#46. Write a query to show host name which have most cheaper total price 

select * from Listings l;
select * from Booking_Details bd;


select l.host_name,
	   sum(bd.price) as total_price
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
group by l.host_name 
order by total_price
limit 1;









#47. Write a query to show host name which have most costly total price 

select * from Listings l;
select * from Booking_Details bd;


select l.host_name,
	   sum(bd.price) as total_price
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
group by l.host_name 
order by total_price desc
limit 1;








#48. Write a query to show host name which have max price using sub-query

select * from Listings l;
select * from Booking_Details bd;



select distinct l.host_name
from Listings l
where l.id = (
	select listing_id
	from Booking_Details bd
	order by bd.price desc
	limit 1
);







#49. Write a query to show neighbourhood_group where price is less than 100

select * from Listings l;
select * from Booking_Details bd;

select distinct l.neighbourhood_group 
from Listings l
where l.id in (
	select listing_id
	from Booking_Details bd
	where bd.price < 100
);









#50. Write a query to find max price, average availability_365 for each room type and order in ascending by maximum price.

select * from Listings l;
select * from Booking_Details bd;

select l.room_type,
	   max(bd.price) max_price,
	   avg(bd.availability_365) avg_availability_365
from Listings l
inner join Booking_Details bd
	on bd.listing_id = l.id
group by l.room_type
order by max_price;























