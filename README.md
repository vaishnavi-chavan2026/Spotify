# Spotify SQL Project Analysis

## Project Overview
This project analyzes Spotify track data using SQL.  
The dataset contains information about artists, tracks, albums, streams, views, likes, comments, audio features, and platform performance.

## Table Name
spotify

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

## Topics Covered
- Basic SELECT queries
- Filtering
- Aggregations
- GROUP BY
- Window functions
- CTEs
- Subqueries

## Practice Questions

### Easy Level
1. Retrieve tracks with more than 1 billion streams.
2. List all albums with artists.
3. Get total comments where licensed = TRUE.
4. Find tracks with album_type = single.
5. Count total tracks by each artist.

### Medium Level
6. Average danceability by album.
7. Top 5 tracks by energy.
8. Tracks with views and likes where official_video = TRUE.
9. Total views by album.
10. Tracks streamed more on Spotify than YouTube.

### Advanced Level
11. Top 3 most-viewed tracks for each artist.
12. Tracks where liveness is above average.
13. Energy difference by album using WITH clause.
14. Cumulative sum of likes ordered by views.
15. Energy-to-liveness ratio greater than 1.2.

## Tools Used
- SQL
- PostgreSQL / MySQL
- GitHub