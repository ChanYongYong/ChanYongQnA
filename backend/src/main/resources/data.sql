-- 사용자 더미 데이터
INSERT INTO users (username, password_hash)
VALUES
    ('alice', 'hash_alice_123'),
    ('bob', 'hash_bob_123');

-- Alice(id=1)에게 온 질문들
INSERT INTO questions (to_user_id, anonymous_name, body, status)
VALUES
    (1, '익명', '오늘 추천할 만한 책 있어?', 'PENDING'),
    (1, NULL, '개발 공부 루틴 어떻게 잡아?', 'ANSWERED'),
    (1, '철수', '연락처 알려줘', 'REJECTED');

-- Bob(id=2)에게 온 질문
INSERT INTO questions (to_user_id, anonymous_name, body, status)
VALUES
    (2, '익명', '여행지 추천해줘', 'ANSWERED');

-- ANSWERED 상태인 질문에만 답변 생성
INSERT INTO answers (question_id, responder_user_id, body)
VALUES
    (2, 1, '하루 1~2시간이라도 매일 고정하고, 주간 목표를 쪼개서 체크하는 방식이 좋아.'),
    (4, 2, '계절 따라 다른데, 겨울이면 온천/눈축제 있는 곳이 무난해.');