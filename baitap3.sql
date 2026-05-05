-- thiết kế I/O & Luồng
-- input: min_trust_score
-- Nếu min_trust_score = NULL
-- gán = 80 (giá trị mặc định)
-- Nếu min_trust_score < 0
-- gán = 0 (không cho số âm)
-- Nếu min_trust_score > 100
-- gán = 100 (giới hạn tối đa)
-- Sau đó mới truyền vào SQL

--  sửa lại code theo đúng yêu cầu
SELECT *
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= :min_trust_score
ORDER BY distance_km ASC, trust_score DESC;

-- giải thích
-- WHERE
-- Lấy tài xế đang rảnh
-- Và đủ điểm tín nhiệm
-- ORDER BY
-- distance_km ASC → gần nhất lên trước
-- trust_score DESC → nếu cùng khoảng cách → điểm cao hơn ưu tiên