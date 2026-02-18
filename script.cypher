// ==========================================
// 0. LIMPEZA (Opcional - Cuidado em Produção!)
// ==========================================
MATCH (n) DETACH DELETE n;

// ==========================================
// 1. CRIANDO CONSTRAINTS (Regras de Unicidade)
// ==========================================
// Garante que não teremos usuários ou filmes duplicados
CREATE CONSTRAINT IF NOT EXISTS FOR (u:User) REQUIRE u.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (m:Movie) REQUIRE m.title IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (s:Serie) REQUIRE s.title IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (g:Genre) REQUIRE g.name IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (a:Actor) REQUIRE a.name IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (d:Director) REQUIRE d.name IS UNIQUE;

// ==========================================
// 2. POPULANDO O BANCO DE DADOS
// ==========================================

// --- Criando Gêneros ---
CREATE (scifi:Genre {name: 'Sci-Fi'})
CREATE (drama:Genre {name: 'Drama'})
CREATE (action:Genre {name: 'Action'})
CREATE (comedy:Genre {name: 'Comedy'})
CREATE (fantasy:Genre {name: 'Fantasy'})

// --- Criando Diretores ---
CREATE (nolan:Director {name: 'Christopher Nolan'})
CREATE (vince:Director {name: 'Vince Gilligan'})
CREATE (wachowski:Director {name: 'Lana Wachowski'})
CREATE (tarantino:Director {name: 'Quentin Tarantino'})
CREATE (gerwig:Director {name: 'Greta Gerwig'})

// --- Criando Atores ---
CREATE (keanu:Actor {name: 'Keanu Reeves'})
CREATE (dicaprio:Actor {name: 'Leonardo DiCaprio'})
CREATE (cranston:Actor {name: 'Bryan Cranston'})
CREATE (margot:Actor {name: 'Margot Robbie'})
CREATE (cillian:Actor {name: 'Cillian Murphy'})
CREATE (uma:Actor {name: 'Uma Thurman'})

// --- Criando Filmes (Movies) e Conectando ---
CREATE (matrix:Movie {title: 'The Matrix', year: 1999})
  -[:IN_GENRE]->(scifi),
  (matrix)-[:IN_GENRE]->(action),
  (keanu)-[:ACTED_IN]->(matrix),
  (wachowski)-[:DIRECTED]->(matrix)

CREATE (inception:Movie {title: 'Inception', year: 2010})
  -[:IN_GENRE]->(scifi),
  (inception)-[:IN_GENRE]->(action),
  (dicaprio)-[:ACTED_IN]->(inception),
  (cillian)-[:ACTED_IN]->(inception),
  (nolan)-[:DIRECTED]->(inception)

CREATE (oppenheimer:Movie {title: 'Oppenheimer', year: 2023})
  -[:IN_GENRE]->(drama),
  (cillian)-[:ACTED_IN]->(oppenheimer),
  (nolan)-[:DIRECTED]->(oppenheimer)

CREATE (barbie:Movie {title: 'Barbie', year: 2023})
  -[:IN_GENRE]->(comedy),
  (margot)-[:ACTED_IN]->(barbie),
  (gerwig)-[:DIRECTED]->(barbie)

CREATE (killbill:Movie {title: 'Kill Bill', year: 2003})
  -[:IN_GENRE]->(action),
  (uma)-[:ACTED_IN]->(killbill),
  (tarantino)-[:DIRECTED]->(killbill)

CREATE (pulpfiction:Movie {title: 'Pulp Fiction', year: 1994})
  -[:IN_GENRE]->(drama),
  (uma)-[:ACTED_IN]->(pulpfiction),
  (tarantino)-[:DIRECTED]->(pulpfiction)

// --- Criando Séries (Series) e Conectando ---
CREATE (bb:Serie {title: 'Breaking Bad', seasons: 5})
  -[:IN_GENRE]->(drama),
  (cranston)-[:ACTED_IN]->(bb),
  (vince)-[:DIRECTED]->(bb)

CREATE (stranger:Serie {title: 'Stranger Things', seasons: 4})
  -[:IN_GENRE]->(scifi),
  (stranger)-[:IN_GENRE]->(fantasy)

CREATE (office:Serie {title: 'The Office', seasons: 9})
  -[:IN_GENRE]->(comedy)

CREATE (got:Serie {title: 'Game of Thrones', seasons: 8})
  -[:IN_GENRE]->(fantasy),
  (got)-[:IN_GENRE]->(drama)

// --- Criando Usuários (10 Users) e seus Ratings (WATCHED) ---

// User 1: Fã de Sci-Fi e Ação (João Luiz - Você!)
CREATE (u1:User {id: 1, name: 'Joao Luiz'})
CREATE (u1)-[:WATCHED {rating: 5}]->(matrix)
CREATE (u1)-[:WATCHED {rating: 5}]->(inception)
CREATE (u1)-[:WATCHED {rating: 4}]->(stranger)
CREATE (u1)-[:WATCHED {rating: 2}]->(barbie) // Não curtiu tanto

// User 2: Fã de Drama e Tarantino
CREATE (u2:User {id: 2, name: 'Ana'})
CREATE (u2)-[:WATCHED {rating: 5}]->(pulpfiction)
CREATE (u2)-[:WATCHED {rating: 5}]->(killbill)
CREATE (u2)-[:WATCHED {rating: 5}]->(bb)
CREATE (u2)-[:WATCHED {rating: 4}]->(oppenheimer)

// User 3: O "Mainstream" (Gosta do que tá na moda)
CREATE (u3:User {id: 3, name: 'Carlos'})
CREATE (u3)-[:WATCHED {rating: 5}]->(barbie)
CREATE (u3)-[:WATCHED {rating: 5}]->(oppenheimer)
CREATE (u3)-[:WATCHED {rating: 3}]->(matrix)

// Outros usuários para gerar volume
CREATE (u4:User {id: 4, name: 'Duda'})-[:WATCHED {rating: 5}]->(barbie)
CREATE (u5:User {id: 5, name: 'Edu'})-[:WATCHED {rating: 4}]->(inception)
CREATE (u6:User {id: 6, name: 'Fabi'})-[:WATCHED {rating: 5}]->(office)
CREATE (u7:User {id: 7, name: 'Gui'})-[:WATCHED {rating: 5}]->(got)
CREATE (u8:User {id: 8, name: 'Hélio'})-[:WATCHED {rating: 1}]->(office) // Hater de comédia
CREATE (u9:User {id: 9, name: 'Iara'})-[:WATCHED {rating: 5}]->(matrix)
CREATE (u10:User {id: 10, name: 'Jorge'})-[:WATCHED {rating: 4}]->(pulpfiction);