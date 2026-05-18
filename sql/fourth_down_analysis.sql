====================================
Fourth Down Conversion Success Rates
====================================
SELECT
    posteam,
    COUNT(*) AS go_for_it_attempts,
    ROUND(AVG(first_down), 3) AS conversion_rate
FROM fourth_downs
WHERE decision = 'go_for_it'
GROUP BY posteam
HAVING COUNT(*) >= 10
ORDER BY conversion_rate DESC
LIMIT 10;

=====================================================
Most Aggressive Fourth Down Situations by Yards to Go
=====================================================
SELECT
    ydstogo,
    COUNT(*) AS total_plays,
    SUM(
        CASE
            WHEN decision = 'go_for_it' THEN 1
            ELSE 0
        END
    ) AS go_for_it_attempts,
    ROUND(AVG(
            CASE
                WHEN decision = 'go_for_it' THEN 1
                ELSE 0
            END
        ), 3
    ) AS aggressiveness_rate
FROM fourth_downs
GROUP BY ydstogo
HAVING COUNT(*) >= 20
ORDER BY aggressiveness_rate DESC
LIMIT 10;

============================================
Fourth Down Aggressiveness by Field Position
============================================
SELECT
    COUNT(*) AS total_plays,
    CASE
        WHEN yardline_100 BETWEEN 75 AND 100 THEN 'Backed Up'
        WHEN yardline_100 BETWEEN 50 AND 74 THEN 'Own Territory/Midfield'
        WHEN yardline_100 BETWEEN 21 AND 49 THEN 'Opponent Territory'
        WHEN yardline_100 BETWEEN 1 AND 20 THEN 'Red Zone'
        ELSE 'Other'
    END AS field_position,
    ROUND(AVG(
            CASE
                WHEN decision = 'go_for_it' THEN 1
                ELSE 0
            END
        ), 3
    ) AS aggressiveness_rate
FROM fourth_downs
GROUP BY field_position
ORDER BY aggressiveness_rate DESC;

==================================================
Historical 4th Down Aggressiveness Trend 2018-2025
==================================================
SELECT
    season,
    COUNT(*) AS total_4th_downs,
    ROUND(AVG(
        CASE
            WHEN decision = 'go_for_it' THEN 1
            ELSE 0
        END
        ), 3
    ) AS aggressiveness_rate
FROM fourth_downs
GROUP BY season
ORDER BY season;