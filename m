From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql{,TestHook}: avoid running postgresql during builds on darwin
Date: Sun, 23 Mar 2025 18:07:33 +0000
Message-ID: <392430.c2746346419@nixpkgs.nixlore.dev>
In-Reply-To: <392430@nixpkgs.nixlore.dev>
References: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430#issuecomment-2746346419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392430`

---
### `x86_64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- haskellPackages.rel8
- haskellPackages.rel8.doc
- khoj
- khoj.dist
- maubot
- maubot.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- python312Packages.maubot
- python312Packages.maubot.dist
- python312Packages.ormar
- python312Packages.ormar.dist
- python313Packages.ormar
- python313Packages.ormar.dist

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.langgraph
- python312Packages.langgraph.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist

  :white_check_mark: 61 packages built:

- haskellPackages.bcp47-orphans
- haskellPackages.bcp47-orphans.doc
- haskellPackages.espial
- haskellPackages.espial.doc
- haskellPackages.esqueleto
- haskellPackages.esqueleto-compat
- haskellPackages.esqueleto-compat.doc
- haskellPackages.esqueleto.doc
- haskellPackages.persistent-pagination
- haskellPackages.persistent-pagination.doc
- haskellPackages.persistent-sql-lifted
- haskellPackages.persistent-sql-lifted.doc
- haskellPackages.persistent-typed-db
- haskellPackages.persistent-typed-db.doc
- haskellPackages.type-level-kv-list-esqueleto
- haskellPackages.type-level-kv-list-esqueleto.doc
- heisenbridge
- heisenbridge.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- nominatim
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prefect
- prefect.dist
- python312Packages.asyncpg
- python312Packages.asyncpg.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.orm
- python312Packages.orm.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.asyncpg
- python313Packages.asyncpg.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python313Packages.orm
- python313Packages.orm.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist

---
### `aarch64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- haskellPackages.rel8
- haskellPackages.rel8.doc
- khoj
- khoj.dist
- maubot
- maubot.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- private-gpt
- private-gpt.dist
- python312Packages.maubot
- python312Packages.maubot.dist
- python312Packages.ormar
- python312Packages.ormar.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.ormar
- python313Packages.ormar.dist

  :x: 4 packages failed to build:

- python312Packages.langgraph
- python312Packages.langgraph.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist

  :white_check_mark: 61 packages built:

- haskellPackages.bcp47-orphans
- haskellPackages.bcp47-orphans.doc
- haskellPackages.espial
- haskellPackages.espial.doc
- haskellPackages.esqueleto
- haskellPackages.esqueleto-compat
- haskellPackages.esqueleto-compat.doc
- haskellPackages.esqueleto.doc
- haskellPackages.persistent-pagination
- haskellPackages.persistent-pagination.doc
- haskellPackages.persistent-sql-lifted
- haskellPackages.persistent-sql-lifted.doc
- haskellPackages.persistent-typed-db
- haskellPackages.persistent-typed-db.doc
- haskellPackages.type-level-kv-list-esqueleto
- haskellPackages.type-level-kv-list-esqueleto.doc
- heisenbridge
- heisenbridge.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- nominatim
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prefect
- prefect.dist
- python312Packages.asyncpg
- python312Packages.asyncpg.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.orm
- python312Packages.orm.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.asyncpg
- python313Packages.asyncpg.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python313Packages.orm
- python313Packages.orm.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist

---

none of the failures seem related to me.
