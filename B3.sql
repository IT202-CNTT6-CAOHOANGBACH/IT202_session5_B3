SELECT driver_id, name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
AND trust_score >= :min_trust_score
AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;
-- I/O & Logic (Backend):

-- Input:
-- min_trust_score (từ config)
-- Logic:
-- if min_trust_score < 0 → set min_trust_score = 0
-- if min_trust_score > 100 → set min_trust_score = 100
-- else → giữ nguyên
-- Sau đó truyền vào query