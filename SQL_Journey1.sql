# Data Profiling — Understanding Each Table
SELECT 'ipl_matches_data' AS IPL_DATA, 
		COUNT(*) AS Total_Rows
FROM ipl_matches_data
UNION ALL
SELECT 'players-data-updated',
		COUNT(*) AS Total_Rows
FROM `ipl_data`.`players-data-updated`
UNION ALL
SELECT 'teams_data',
	COUNT(*) AS Total_Rows
FROM teams_data;

# 2.Season-Wise Match Count
SELECT season,
	   COUNT(*) AS Matches_Played
FROM ipl_matches_data
WHERE season IS NOT NULL
GROUP BY season
ORDER BY season;

# 3. Team- Wise Match Wins by Season
SELECT season,
	   match_winner AS team_name,
       COUNT(*) AS matches_won
FROM ipl_matches_data
WHERE match_winner IS NOT NULL AND match_winner <> ''
GROUP BY season, match_winner
ORDER BY season DESC, matches_won DESC;

# 4. Most Successful Teams (Overall Wins)
SELECT match_winner AS team_name,
       COUNT(*) AS total_wins
FROM ipl_matches_data
WHERE match_winner IS NOT NULL AND match_winner <> ''
GROUP BY match_winner
ORDER BY total_wins DESC
LIMIT 5;

