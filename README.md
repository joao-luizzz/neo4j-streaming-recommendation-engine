# 🎬 Neo4j Streaming Recommendation Engine

[![Neo4j](https://img.shields.io/badge/Database-Neo4j-blue?style=for-the-badge&logo=neo4j)](https://neo4j.com/)
[![Cypher](https://img.shields.io/badge/Query-Cypher-orange?style=for-the-badge)](https://neo4j.com/developer/cypher/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

Este repositório contém a implementação de um **conhecimento em grafo (Knowledge Graph)** para um serviço de streaming, utilizando o banco de dados orientado a grafos **Neo4j**. O foco do projeto é demonstrar como relacionamentos complexos podem gerar recomendações poderosas e precisas.

## 🧠 Arquitetura do Modelo (Schema)

Diferente dos bancos relacionais (SQL) onde seriam necessários múltiplos *JOINs* lentos, aqui a conexão é nativa. O modelo foi estruturado com os seguintes componentes:

- **Labels (Nós):** `User`, `Movie`, `Serie`, `Genre`, `Actor`, `Director`.
- **Relacionamentos:** - `WATCHED`: Conecta usuários ao conteúdo (contém a propriedade `rating`).
  - `ACTED_IN`: Conecta atores aos filmes/séries.
  - `DIRECTED`: Conecta diretores à produção.
  - `IN_GENRE`: Categoriza o conteúdo.

![Estrutura do Grafo](visualisation.png)

## 📊 Visualização dos Dados

O banco foi populado com **36 nós** e **47 relacionamentos**, simulando um ambiente real de interação entre usuários e catálogo.

![Grafo Populado](visualisation(2).png)

## 🔍 O "Pulo do Gato": Lógica de Recomendação

A grande vantagem deste projeto é a query de **Filtragem Colaborativa**. Ela busca usuários que assistiram e deram nota máxima (rating 5) aos mesmos filmes que eu, e então sugere o que eles assistiram que eu ainda não vi.

```cypher
MATCH (eu:User {name: 'Joao Luiz'})-[:WATCHED {rating: 5}]->(m:Movie)<-[:WATCHED {rating: 5}]-(outro:User)
MATCH (outro)-[:WATCHED {rating: 5}]->(rec)
WHERE NOT (eu)-[:WATCHED]->(rec)
RETURN rec.title AS Recomendacao, count(*) AS Relevancia
ORDER BY Relevancia DESC

O Gemini disse

Para um estudante de Análise e Desenvolvimento de Sistemas na FATEC, ter um README "GOAT" (Greatest of All Time) significa mostrar que você domina a teoria (modelagem de grafos), a prática (Cypher/Neo4j) e a visão de negócio (Sistemas de Recomendação).

Aqui está o código pronto para você copiar e colar no seu arquivo README.md. Ele já está ajustado para os nomes dos prints que você me mandou:
Markdown

# 🎬 Neo4j Streaming Recommendation Engine

[![Neo4j](https://img.shields.io/badge/Database-Neo4j-blue?style=for-the-badge&logo=neo4j)](https://neo4j.com/)
[![Cypher](https://img.shields.io/badge/Query-Cypher-orange?style=for-the-badge)](https://neo4j.com/developer/cypher/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

Este repositório contém a implementação de um **conhecimento em grafo (Knowledge Graph)** para um serviço de streaming, utilizando o banco de dados orientado a grafos **Neo4j**. O foco do projeto é demonstrar como relacionamentos complexos podem gerar recomendações poderosas e precisas.

## 🧠 Arquitetura do Modelo (Schema)

Diferente dos bancos relacionais (SQL) onde seriam necessários múltiplos *JOINs* lentos, aqui a conexão é nativa. O modelo foi estruturado com os seguintes componentes:

- **Labels (Nós):** `User`, `Movie`, `Serie`, `Genre`, `Actor`, `Director`.
- **Relacionamentos:** - `WATCHED`: Conecta usuários ao conteúdo (contém a propriedade `rating`).
  - `ACTED_IN`: Conecta atores aos filmes/séries.
  - `DIRECTED`: Conecta diretores à produção.
  - `IN_GENRE`: Categoriza o conteúdo.

![Estrutura do Grafo](visualisation.png)

## 📊 Visualização dos Dados

O banco foi populado com **36 nós** e **47 relacionamentos**, simulando um ambiente real de interação entre usuários e catálogo.

![Grafo Populado](visualisation(2).png)

## 🔍 O "Pulo do Gato": Lógica de Recomendação

A grande vantagem deste projeto é a query de **Filtragem Colaborativa**. Ela busca usuários que assistiram e deram nota máxima (rating 5) aos mesmos filmes que eu, e então sugere o que eles assistiram que eu ainda não vi.

```cypher
MATCH (eu:User {name: 'Joao Luiz'})-[:WATCHED {rating: 5}]->(m:Movie)<-[:WATCHED {rating: 5}]-(outro:User)
MATCH (outro)-[:WATCHED {rating: 5}]->(rec)
WHERE NOT (eu)-[:WATCHED]->(rec)
RETURN rec.title AS Recomendacao, count(*) AS Relevancia
ORDER BY Relevancia DESC

🛠️ Tecnologias e Ferramentas

    Neo4j AuraDB: Instância gerenciada na nuvem.

    Cypher Query Language: Linguagem de consulta para grafos.

    Neo4j Browser: Interface para visualização e execução de queries.