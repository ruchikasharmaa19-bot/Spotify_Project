use Spotifydb;
SELECT *
FROM dbo.Spotify_Data;


SELECT TOP 10
    Track,
    Artist,
    Spotify_Streams_Total
FROM dbo.Spotify_Data
ORDER BY Spotify_Streams_Total DESC;


SELECT TOP 10
    Artist,
    SUM(Spotify_Streams_Total) AS Total_Streams
FROM  dbo.Spotify_Data
GROUP BY Artist
ORDER BY Total_Streams DESC;


SELECT
    AVG(Daily_Streams) AS Average_Daily_Streams
FROM dbo.Spotify_Data;


SELECT
    Artist,
    COUNT(*) AS Number_of_Tracks
FROM dbo.Spotify_Data
GROUP BY Artist
ORDER BY Number_of_Tracks DESC;


SELECT
    Track,
    Artist,
    Spotify_Streams_Total,

    AVG(Spotify_Streams_Total) OVER (
        PARTITION BY Artist
    ) AS Artist_Average_Streams

FROM dbo.Spotify_Data
ORDER BY Artist, Spotify_Streams_Total DESC;