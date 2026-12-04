-- Netflix Data Analysis using SQL
-- Solutions of 15 business problems
Select * from Netflix
-- 1. Count the number of Movies vs TV Shows

SELECT 
TYPE,
COUNT(*)
from Netflix
group by 1;



-- 2. Find the most common rating for movies and TV shows
Select 
    type,
	rating
from	
   ( Select 
       type,
       rating,
       count(*) as rating_count,
	   rank() over (PARTITION by type order by count(*) DESC) as ranks
    from Netflix
    group by 1,2
) as t1
where ranks = 1


-- 3. List all movies released in a specific year (e.g., 2020)
Select *
from Netflix
where release_year = 2020





-- 4. Find the top 5 countries with the most content on Netflix

Select 
    UNNEST(STRING_TO_ARRAY(country, ',')) as new_country,
	count(show_id) as total_content
from Netflix
Group by 1
order by 2 DESC
limit 5;



-- 5. Identify the longest movie
Select * from Netflix
where 
     type = 'Movie'
     and 
	 duration = (select max(duration) from Netflix)



-- 6. Find content added in the last 6 years
Select 
    *
from Netflix
where
    TO_DATE(date_added,'Month DD,YYYY') >= current_date - interval '6 years'


-- 7. Find all the movies/TV shows by director 'Rajiv Chilaka'!

Select * from Netflix
where director ILIKE '%Rajiv Chilaka%'



-- 8. List all TV shows with more than 5 seasons
Select * 
      from Netflix

      where 
	      type = 'TV Show'
		  and
		  SPLIT_PART(duration, ' ', 1)::INT > 5

-- 9. Count the number of content items in each genre
Select 
     UNNEST(STRING_TO_ARRAY(listed_in, ',')) as genre,
	 count(show_id) as total_countent
from Netflix
Group by 1




-- 10. Find each year and the average numbers of content release by India on netflix. 
-- return top 5 year with highest avg content release !

SELECT 
      EXTRACT(YEAR FROM TO_DATE(date_added, 'Month DD,YYYY')) as year,
	  COUNT(*) as yearly_content ,
	  ROUND(
	  COUNT(*)::numeric/(SELECT COUNT(*) FROM Netflix )::numeric * 100,2) as avg_content_per_year
from Netflix
where country = 'India'
Group by 1



-- 11. List all movies that are documentaries
Select * from Netflix
where listed_in ILIKE '%documentaries'



-- 12. Find all content without a director
Select * from Netflix
where director is null

-- 13. Find how many movies actor 'Salman Khan' appeared in last 10 years!
Select * from Netflix
where 
     casts ILIKE '%Salman khan%'
	 and
	 release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10


-- 14. Find the top 10 actors who have appeared in the highest number of movies produced in India.


Select 
UNNEST(STRING_TO_ARRAY(casts, ',')) as actors,
count(*) as total_content
from netflix
where country Ilike '%india'
group by 1
order by 2 desc
limit 10;


/*
Question 15:
Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
the description field. Label content containing these keywords as 'Bad' and all other 
content as 'Good'. Count how many items fall into each category.
*/
SELECT 
*,
    CASE
	WHEN
	    description Ilike '%kill%' or
		description ILIKE '%violence%' THEN 'Bad_Content'
		ELSE 'GOOD_Content'
	END category
from netflix
















