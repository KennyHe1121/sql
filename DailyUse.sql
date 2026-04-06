/* region ========== ** Updating Exist ** ========== */
SET DATEFIRST 1; -- Monday = first day

SELECT DATENAME(WEEKDAY, CAST([start_time] AS DATE)) AS [Day],
       CAST([start_time] AS DATE) AS [Date],
       COUNT(*) AS [Count]
  FROM [dbo].[Gen_Conversation_Aggregate_STG]
 WHERE CAST([start_time] AS DATE) > '2026-01-01'
   AND CAST([start_time] AS DATE) <= '2026-01-31'
 GROUP BY CAST([start_time] AS DATE),
          DATENAME(WEEKDAY, CAST([start_time] AS DATE)),
          DATEPART(WEEKDAY, CAST([start_time] AS DATE))
 ORDER BY DATEPART(WEEKDAY, CAST([start_time] AS DATE)), CAST([start_time] AS DATE);
/* endregion */