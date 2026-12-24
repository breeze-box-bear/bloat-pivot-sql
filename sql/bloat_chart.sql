WITH stats AS (
  SELECT relname, n_live_tup, n_dead_tup
  FROM pg_stat_user_tables
  WHERE n_live_tup + n_dead_tup > 0
)
SELECT relname,
       repeat('#', CAST(20.0 * n_dead_tup / (n_live_tup + n_dead_tup) AS int)) AS bar
FROM stats
ORDER BY n_dead_tup DESC;