use hw_2;

-- Query One: Average Price of Foods at Each Restaurant --

select restaurants.restID, restaurants.name, avg(foods.price) as avg_price
from restaurants join serves on restaurants.restID=serves.restID
				 join foods on serves.foodID=foods.foodID
group by restaurants.restID, restaurants.name;

-- Query Two: Maximum Food Price at Each Restaurant --

select restaurants.restID, restaurants.name, max(foods.price) as max_price
from restaurants join serves on restaurants.restID=serves.restID
				 join foods on serves.foodID=foods.foodID
group by restaurants.restID, restaurants.name;

-- Query Three: Count of Different Food Types Served at Each Restaurant --

select restaurants.restID, restaurants.name, count(distinct foods.type) as food_count
from restaurants join serves on restaurants.restID=serves.restID
				 join foods on serves.foodID=foods.foodID
group by restaurants.restID, restaurants.name;

-- Query Four: Average Price of Foods Served by Each Chef --

select chefs.chefID, chefs.name, avg(foods.price) as avg_price
from chefs join works on chefs.chefID=works.chefID
		   join serves on works.restID=serves.restID
           join foods on serves.foodID=foods.foodID
group by chefs.chefID, chefs.name;

-- Query Five: Find the Restaurant with the Highest Average Food Price --

select restaurants.restID, restaurants.name, avg(foods.price) as avg_price
from restaurants join serves on restaurants.restID=serves.restID
				 join foods on serves.foodID=foods.foodID
group by restaurants.restID, restaurants.name
order by avg_price desc
limit 1;


