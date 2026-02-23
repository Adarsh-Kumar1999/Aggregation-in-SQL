USE WORLD;

## Question 1 : Count how many cities are there in each country?
SELECT co.Country_Name AS Country,
COUNT(ci.ID) AS Total_Cities
FROM country co
LEFT JOIN city ci
ON co.Country_code = ci.CountryCode
GROUP BY co.Country_Name
ORDER BY Total_Cities DESC;

## Question 2 : Display all continents having more than 30 countries.
SELECT Continent,
COUNT(*) AS Total_Countries
FROM country
GROUP BY Continent
HAVING COUNT(*) > 30;

## Question 3 : List regions whose total population exceeds 200 million.
SELECT Region,
SUM(City_Pop) AS Total_Population
FROM country
GROUP BY Region
HAVING SUM(City_Pop) > 200000000;

## Question 4 : Find the top 5 continents by average GNP per country.
SELECT Continent,
AVG(GNP) AS Avg_GNP
FROM country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;
## Question 5 : Find the total number of official languages spoken in each continent.
SELECT co.Continent,
COUNT(DISTINCT cl.Language) AS Total_Official_Languages
FROM country co
JOIN countrylanguage cl
ON co.Country_code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY co.Continent;

## Question 6 : Find the maximum and minimum GNP for each continent
SELECT Continent,
MAX(GNP) AS Max_GNP,
MIN(GNP) AS Min_GNP
FROM country
GROUP BY Continent;

## Question 7 : Find the country with the highest average city population
SELECT co.Country_Name AS Country,
AVG(ci.City_Pop) AS Avg_City_Population
FROM country co
JOIN city ci
ON co.Country_code = ci.CountryCode
GROUP BY co.Country_Name
ORDER BY Avg_City_Population DESC
LIMIT 1;

## Question 8 : List continents where the average city population is greater than 200,000.
SELECT co.Continent,
AVG(ci.City_Pop) AS Avg_City_Population
FROM country co
JOIN city ci
ON co.Country_code = ci.CountryCode
GROUP BY co.Continent
HAVING AVG(ci.City_Pop) > 200000;

## Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.

SELECT Continent,
SUM(Country_Pop) AS Total_Population,
AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
ORDER BY Avg_Life_Expectancy DESC;

## Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.
SELECT Continent,
SUM(Country_Pop) AS Total_Population,
AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM country
GROUP BY Continent
HAVING SUM(Country_Pop) > 200000000
ORDER BY Avg_Life_Expectancy DESC
LIMIT 3;







