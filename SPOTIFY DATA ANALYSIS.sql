--EDA
SELECT COUNT(*) FROM public.spotify

--how many artist we have?
SELECT COUNT (DISTINCT artist) FROM public.spotify;
--how many album we have?
SELECT COUNT (DISTINCT album) FROM public.spotify;
--what are the different types of albums we have?
SELECT DISTINCT album_type FROM public.spotify;

--what is max duration?
SELECT MAX(duration_min) FROM public.spotify;
SELECT MIN(duration_min) FROM public.spotify;
--which songs have 0 duration?
SELECT * From spotify WHERE duration_min = 0;
--delete those songs
DELETE FROM spotify WHERE duration_min = 0;
SELECT * From spotify WHERE duration_min = 0;


-- Data Analysis -Easy 

-- names of all tracks that have more than 1 billion streams
SELECT * FROM public.spotify 
WHERE stream > 1000000000 ;

-- all albums along with their respective artists
SELECT album,artist FROM public.spotify ORDER BY 1;  --ORDER BY artist(column 1)

-- Get the total number of comments for tracks where licensed = TRUE
SELECT SUM(comments) as total_comments FROM public.spotify WHERE licensed = 'true';

-- Find all tracks that belong to the album type single
SELECT * FROM public.spotify WHERE album_type ILIKE 'single';

-- Count the total number of tracks by each artist
Select artist, count(*) as total_no_songs from public.spotify group by artist;

--above query to sort in des order
Select artist, count(*) as total_no_songs from public.spotify group by artist order by 2 desc;

--medium level 
--Calculate the average danceability of tracks in each album
Select album avg(danceability) as avg_danceability from public.spotify group by 1 order by 2 desc;
--Find the top 5 tracks with the highest energy values
select track, MAX(energy) from public.spotify group by 1 order by 2 desc limit 5;
--List all tracks along with their views and likes where official_video = TRUE
select track, sum(views) as total_views, sum(likes) as total_likes from public.spotify where official_video = 'true' group by 1 order by 2 desc;
--For each album, calculate the total views of all associated tracks 
select album,track, sum(views) from public.spotify group by 1,2;

--Retrieve the track names that have been streamed on Spotify more than YouTube

SELECT * FROM 
(select track,
    --most_played_on,
	COALESCE(sum(case whenmost_played_on ='Youtube' then stream as streamed_on_yt),0), 
	COALESCE(sum(case whenmost_played_on ='Spotify' then stream as streamed_on_spotify),0), 
	from public.spotify
	group by 1) as t1
	WHERE streamed_on_spotify > streamed_on_yt 
	and streamed_on_yt <> 0 



-- Tough

--Write a query to find tracks where the liveness score is above the average
SELECT track,liveness from public.spotify 
where liveness> (select avg(liveness) from public.spotify)

--Find the top 3 most-viewed tracks for each artist using window functions





--Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album
with cte 
as 
(select album, 
   MAX(energy) as highest_energy, Min(energy) as min_energy,
   
   from public.spotify 
   group by 1)
 select 
    album,
	highest_energy - lowest_energy as energy_diff
from cte 

--Find tracks where the energy-to-liveness ratio is greater than 1.2
--Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions

	
	

