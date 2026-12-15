-- Active: 1795699933796@@127.0.0.1@3306@miniforum_sara
-- Active: 1795072288769@@127.0.0.1@3306@miniforum_sara-- Active: 1795072288769@@127.0.0.1@3306@ludotheque-- Active: 1795072288769@@127.0.0.1@3306@test-- Active: 1795072288769@@127.0.0.1@3306@phpmyadmin


-- 2.1
SELECT pseudo, email
FROM users 

-- 2.2
SELECT email
FROM users 
WHERE pseudo='lea'

-- 2.3
SELECT cree_le
FROM topics
WHERE titre='Erreur 1064, que faire ?'

-- 2.4
SELECT pseudo,cree_le
FROM users
WHERE cree_le >'2026-01-05'

-- 2.5
SELECT pseudo,cree_le
FROM users
WHERE cree_le >'2026-01-12'

-- 2.6
SELECT pseudo,cree_le
FROM users
WHERE (cree_le <'2025-09-05' OR cree_le >'2026-01-01' ) AND pseudo <> 'malik'

-- 3.1
SELECT titre,cree_le
FROM topics
ORDER BY cree_le DESC
LIMIT  5

-- 3.2
SELECT pseudo
FROM users
ORDER BY pseudo 

-- 3.3
SELECT pseudo
FROM users
ORDER BY cree_le 
LIMIT 3

-- 3.4
SELECT titre
FROM topics
WHERE titre LIKE '%git%' 


-- 3.5
SELECT titre
FROM topics
WHERE titre LIKE '%?' 

-- 3.6
SELECT titre
FROM topics
WHERE cree_le  BETWEEN '2025-12-01' AND '2025-12-31'

-- 3.7
SELECT `idPost`, cree_le
FROM posts
WHERE cree_le >= '2025-09-18 ' AND cree_le < '2025-09-19 '

-- 3.8
SELECT pseudo, email
FROM users
WHERE pseudo IN ('lea','sarah','zoe')

-- 3.9
-- SELECT `idUser`
-- FROM users
-- WHERE cree_le 

-- 4.1
SELECT `idPost` ,COUNT(*) AS nb_message
FROM posts
ORDER BY nb_message DESC

-- 4.2
SELECT COUNT(*), MIN(cree_le), MAX(cree_le)
FROM posts

-- 4.3
SELECT COUNT(*) AS nb_message_26
FROM posts
WHERE cree_le >= '2026-01-01'

-- 4.4
SELECT COUNT(DISTINCT `idUser`) AS nb_personnes
FROM posts

-- 4.5
SELECT  AVG(CHAR_LENGTH(contenu)) , SUM(CHAR_LENGTH(contenu))
FROM posts

-- 5.1
SELECT `idTopic`, COUNT(*) AS nb_messages
FROM posts
GROUP BY `idTopic`

-- 5.2
SELECT  `idTopic`, COUNT(*) AS nb_messages
FROM posts
GROUP BY `idTopic`
ORDER BY nb_messages DESC

-- 5.3
SELECT  `idTopic`, COUNT(*) AS nb_messages
FROM posts
GROUP BY `idTopic`
HAVING nb_messages >5

-- 5.4
SELECT  `idUser`, COUNT(*) AS nb_messages
FROM posts
GROUP BY `idUser`
ORDER BY nb_messages DESC

-- 5.5
SELECT  `idUser`, COUNT(*) AS nb_messages
FROM posts
GROUP BY `idUser`
HAVING nb_messages >=10

-- 5.6
SELECT  `idPost`, COUNT(*) AS nb_likes
FROM likes
GROUP BY `idPost`
ORDER BY nb_likes DESC

-- 5.7
SELECT  `idPost` , COUNT(*) AS nb_messages 
FROM posts
WHERE cree_le > '2026-01-01'
GROUP BY `idUser`

-- 5.8
SELECT DISTINCT `idTopic` 
FROM posts
GROUP  BY `idPost`
ORDER BY `idTopic`

-- 6.1

SELECT titre
FROM topics
WHERE `idUser`=(SELECT `idUser` FROM users WHERE pseudo='malik')

-- 6.2
SELECT contenu
FROM posts
WHERE `idUser`=(SELECT `idUser` FROM users WHERE pseudo='malik')

-- 6.3
SELECT `idTopic`, cree_le
FROM topics
WHERE `idTopic`=(SELECT `idTopic` FROM topics  WHERE titre ='Ma page est illisible sur mobile')

-- 6.4
SELECT `idPost` 
FROM posts 
WHERE  `idUser`=(SELECT `idUser` FROM users WHERE pseudo='sarah') AND `idTopic`=(SELECT `idTopic` FROM topics  WHERE titre ='Git refuse mon push')


-- 6.5
SELECT `idPost`,cree_le, `idUser` 
FROM posts 
WHERE cree_le =(SELECT MAX(cree_le) FROM posts  ) 

-- 6.6
SELECT `idPost`,contenu
FROM posts
WHERE `idTopic`IN(SELECT  `idTopic` FROM topics WHERE titre LIKE '%git%')

-- 6.7
SELECT `idTopic`,titre
FROM topics
WHERE `idTopic` NOT IN(SELECT  `idTopic` FROM posts )

-- 6.8
SELECT pseudo
FROM users
WHERE `idUser` NOT IN  (SELECT  `idUser` FROM posts )

-- 6.9
SELECT contenu
FROM posts
WHERE `idUser` IN (SELECT `idUser` FROM users WHERE pseudo IN('sarah', 'lea'))

-- 7.1
SELECT `idPost`, cree_le, contenu , `idUser`
FROM posts
ORDER BY cree_le DESC
LIMIT 5

-- 7.2
SELECT cree_le,`idTopic`, COUNT(*) AS dernier_message
FROM posts
GROUP BY `idTopic`
ORDER BY cree_le DESC
LIMIT 5 

-- 7.3
SELECT `idUser` , COUNT(`idTopic`) AS membres_actifs
FROM posts
GROUP BY `idUser`
ORDER BY membres_actifs DESC, `idUser`
LIMIT 3

-- 7.4
SELECT COUNT(DISTINCT `idUser`) AS nb_utilisateurs, COUNT(`idPost`) AS nb_message
FROM posts





















