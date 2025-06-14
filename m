From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 14 Jun 2025 11:26:07 +0000
Message-ID: <407920.c2972625033@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2972625033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407920 --package postgresql_16_jit --package postgresql15Packages.omnigres --package python312Packages.langgraph --package open-webui --package postgresql16Packages.omnigres --package postgresql_14_jit --package python312Packages.langgraph-checkpoint-postgres --package python313Packages.llama-index-vector-stores-postgres --package python313Packages.private-gpt --package postgresql_13_jit --package python312Packages.private-gpt --package postgresql_jit --package private-gpt --package postgresqlPackages.omnigres --package python312Packages.pgvector --package python313Packages.txtai --package python313Packages.langgraph-prebuilt --package python312Packages.txtai --package postgresql_15_jit --package python313Packages.pgvector --package python313Packages.langgraph-checkpoint-postgres --package postgresql14Packages.omnigres --package python312Packages.langgraph-prebuilt --package python312Packages.llama-index-vector-stores-postgres`
Commit: `2b874ec5f71507f4b2b7b909253f07b7610ebfc6`

---
### `x86_64-linux`

  :white_check_mark: 39 packages built:

- open-webui
- open-webui.dist (open-webui.dist.dist)
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit
- private-gpt
- private-gpt.dist (private-gpt.dist.dist)
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist (python312Packages.langgraph-checkpoint-postgres.dist.dist)
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist (python312Packages.langgraph-prebuilt.dist.dist)
- python312Packages.langgraph.dist (python312Packages.langgraph.dist.dist)
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist (python312Packages.llama-index-vector-stores-postgres.dist.dist)
- python312Packages.pgvector
- python312Packages.pgvector.dist (python312Packages.pgvector.dist.dist)
- python312Packages.private-gpt
- python312Packages.private-gpt.dist (python312Packages.private-gpt.dist.dist)
- python312Packages.txtai
- python312Packages.txtai.dist (python312Packages.txtai.dist.dist)
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist (python313Packages.langgraph-checkpoint-postgres.dist.dist)
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist (python313Packages.langgraph-prebuilt.dist.dist)
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist (python313Packages.llama-index-vector-stores-postgres.dist.dist)
- python313Packages.pgvector
- python313Packages.pgvector.dist (python313Packages.pgvector.dist.dist)
- python313Packages.private-gpt
- python313Packages.private-gpt.dist (python313Packages.private-gpt.dist.dist)
- python313Packages.txtai
- python313Packages.txtai.dist (python313Packages.txtai.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 37 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit
- private-gpt
- private-gpt.dist (private-gpt.dist.dist)
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist (python312Packages.langgraph-checkpoint-postgres.dist.dist)
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist (python312Packages.langgraph-prebuilt.dist.dist)
- python312Packages.langgraph.dist (python312Packages.langgraph.dist.dist)
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist (python312Packages.llama-index-vector-stores-postgres.dist.dist)
- python312Packages.pgvector
- python312Packages.pgvector.dist (python312Packages.pgvector.dist.dist)
- python312Packages.private-gpt
- python312Packages.private-gpt.dist (python312Packages.private-gpt.dist.dist)
- python312Packages.txtai
- python312Packages.txtai.dist (python312Packages.txtai.dist.dist)
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist (python313Packages.langgraph-checkpoint-postgres.dist.dist)
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist (python313Packages.langgraph-prebuilt.dist.dist)
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist (python313Packages.llama-index-vector-stores-postgres.dist.dist)
- python313Packages.pgvector
- python313Packages.pgvector.dist (python313Packages.pgvector.dist.dist)
- python313Packages.private-gpt
- python313Packages.private-gpt.dist (python313Packages.private-gpt.dist.dist)
- python313Packages.txtai
- python313Packages.txtai.dist (python313Packages.txtai.dist.dist)

---
### `x86_64-darwin`

  :white_check_mark: 19 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist (python312Packages.langgraph-checkpoint-postgres.dist.dist)
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist (python312Packages.langgraph-prebuilt.dist.dist)
- python312Packages.langgraph.dist (python312Packages.langgraph.dist.dist)
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist (python313Packages.langgraph-checkpoint-postgres.dist.dist)
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist (python313Packages.langgraph-prebuilt.dist.dist)

---
### `aarch64-darwin`

  :white_check_mark: 19 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres
- postgresql_13_jit
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist (python312Packages.langgraph-checkpoint-postgres.dist.dist)
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist (python312Packages.langgraph-prebuilt.dist.dist)
- python312Packages.langgraph.dist (python312Packages.langgraph.dist.dist)
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist (python313Packages.langgraph-checkpoint-postgres.dist.dist)
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist (python313Packages.langgraph-prebuilt.dist.dist)
