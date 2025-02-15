From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Sat, 15 Feb 2025 19:12:33 +0000
Message-ID: <382206.c2661051586@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206#issuecomment-2661051586
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382206`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- khoj

  :x: 13 packages failed to build:

- dbx
- mlflow-server
- open-webui
- python312Packages.langchain-chroma
- python312Packages.langchain-community <https://gist.github.com/natsukium/46970329cb791d97c9bf344038a5a1bd>
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow
- python313Packages.langchain-community
- python313Packages.langchain-mongodb
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 33 packages built:

- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-core
- python312Packages.langchain-groq
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-core
- python313Packages.langchain-groq
- python313Packages.langchain-huggingface
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- python312Packages.langchain-chroma

  :x: 40 packages failed to build:

- dbx
- mlflow-server
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-groq
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-groq
- python313Packages.langchain-huggingface <https://gist.github.com/natsukium/2230ade4b0f12a1b420774db0c8658dc>
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 4 packages built:

- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-tests
- python313Packages.langchain-core

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- khoj
- python312Packages.mmcv
- python312Packages.mmengine

  :x: 45 packages failed to build:

- dbx
- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core <https://gist.github.com/natsukium/d0d1d0ffdc1325d8a7d5812b493b3b7f>
- python312Packages.langchain-groq
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.mlflow
- python312Packages.sagemaker-mlflow
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-groq
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- khoj
- python312Packages.mmcv
- python312Packages.mmengine

  :x: 44 packages failed to build:

- dbx
- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-groq
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.mlflow
- python312Packages.sagemaker-mlflow
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-groq
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 1 package built:

- python312Packages.langchain-core
