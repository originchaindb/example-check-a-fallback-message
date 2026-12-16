-- Check a fallback message
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.screens (id TEXT PRIMARY KEY, connected BIGINT, cached BIGINT, message TEXT);

INSERT INTO unishop.screens VALUES ('A', 1, 1, 'Current'), ('B', 0, 1, 'Saved'), ('C', 0, 0, 'Blank'), ('D', 0, 0, 'Help');

SELECT id, cached, message
FROM unishop.screens
WHERE connected = 0
ORDER BY id;

SELECT id
FROM unishop.screens
WHERE connected = 0
AND cached = 0
AND message = 'Blank';
