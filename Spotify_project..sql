===========================================================================
-- Spotify SQL Project Analysis
-- Table Name: spotify
-- ========================================================================
CREATE TABLE 

DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);

select count(*) from spotify;

select count(distinct artist) from spotify;

select count(distinct channel) from spotify;

select distinct album_type from spotify;

select count(distinct artist) from spotify;

select distinct most_played_on from spotify;

select max(duration_min) from spotify;

select min(duration_min) from spotify;

select * from spotify
where duration_min = 0;

delete from spotify
where duration_min = 0;



----------------------- Easy Level-----------------------------------
--1). Retrieve the names of all tracks that have more than 1 billion streams.
select * from spotify
where stream > 1000000000;

--2). List all albums along with their respective artists.
select distinct album,artist from spotify
order by 1;

--3). Get the total number of comments for tracks where licensed = TRUE.
select sum(comments)as Total_Comments
from spotify
where licensed = 'true';

--4). Find all tracks that belong to the album type single.
select * from spotify
where album_type = 'single';

--5). Count the total number of tracks by each artist.
select artist, count(*)from spotify
group by artist
order by 2 desc;

------------------------Medium Level---------------------------------

--6). Calculate the average danceability of tracks in each album.
select album,avg(danceability) from spotify
group by 1
order by 2 desc;

--7). Find the top 5 tracks with the highest energy values.
select track,energy from spotify 
order by energy desc
limit 5;

--8). List all tracks along with their views and likes where official_video = TRUE.
select track,sum(views),sum(likes)
from spotify
where official_video = 'true'
group by track
order by 2 desc;
-----OR-------
SELECT track, views, likes
FROM spotify
WHERE official_video = TRUE;

--9). For each album, calculate the total views of all associated tracks.
select album,track,sum(views) from spotify
group by album,track;

--10). Retrieve the track names that have been streamed on Spotify more than YouTube
SELECT track, artist, stream, views
FROM spotify
WHERE stream > views;

---------------------Advanced Level----------------------------------

--11).Find the top 3 most-viewed tracks for each artist using window functions
SELECT *
FROM (
  SELECT  artist,track,views,
  DENSE_RANK() OVER (
  PARTITION BY artist ORDER BY views DESC
  ) AS dense_rnk
  FROM spotify
) AS temps
WHERE dense_rnk <= 3;

--12). Write a query to find tracks where the liveness score is above the average
select track, artist, liveness from spotify
where liveness > 
(select avg(liveness) from spotify);

--13). Use a WITH clause to calculate the difference between the 
--highest and lowest energy values for tracks in each album
with energy_status as(select album,max(energy) as max_energy,
min(energy) as min_energy from spotify
group by album)
select album,
max_energy,
min_energy,
(max_energy - min_energy) as different_energy
from energy_status;


--14). Find tracks where the energy-to-liveness ratio is greater than 1.2.
select track,energy / liveness as ratio
from spotify
where liveness > 0
and energy / liveness > 1.2
order by ratio desc;

--15). Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.
select track,
likes,
views,
sum(likes) over (
order by views 
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS cumulative_likes
FROM spotify
order by views desc;




	



































































































































































































































































