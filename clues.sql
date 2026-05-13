-- Clue #1
SELECT name, population
FROM countries
WHERE region = 'Southern Europe'
ORDER BY population ASC
LIMIT 1;


-- Clue #2
SELECT countries.name, countrylanguages.language
FROM countries
JOIN countrylanguages
ON countries.code = countrylanguages.countrycode
WHERE countries.name = 'Holy See (Vatican City State)'
AND countrylanguages.isofficial = true;


-- Clue #3
SELECT countries.name, countrylanguages.language, countrylanguages.percentage
FROM countries
JOIN countrylanguages
ON countries.code = countrylanguages.countrycode
WHERE countrylanguages.language = 'Italian'
AND countrylanguages.percentage = 100;


-- Clue #4
SELECT cities.name
FROM cities
WHERE countrycode = (
    SELECT code
    FROM countries
    WHERE name = 'San Marino'
)
AND name != 'San Marino';


-- Clue #5
SELECT cities.name, countries.name AS country
FROM cities
JOIN countries
ON cities.countrycode = countries.code
WHERE cities.name LIKE 'Serr%'
AND countries.continent = 'South America';


-- Clue #6
SELECT cities.name AS capital_city, countries.name AS country
FROM countries
JOIN cities
ON countries.capital = cities.id
WHERE countries.name = 'Brazil';


-- Clue #7
SELECT cities.name, countries.name AS country, cities.population
FROM cities
JOIN countries
ON cities.countrycode = countries.code
WHERE cities.population = 91084
OR cities.population = 91085;