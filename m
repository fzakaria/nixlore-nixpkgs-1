From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-core: 0.3.15 -> 0.3.31
Date: Wed, 22 Jan 2025 13:41:51 +0000
Message-ID: <375812.c2607283323@nixpkgs.nixlore.dev>
In-Reply-To: <375812@nixpkgs.nixlore.dev>
References: <375812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375812#issuecomment-2607283323
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375812`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- dbx
- khoj

  :x: 17 packages failed to build:

- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 25 packages built:

- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core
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
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- dbx
- khoj
- python312Packages.langchain-chroma

  :x: 17 packages failed to build:

- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 23 packages built:

- mlflow-server
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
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
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- dbx
- khoj
- python312Packages.mmcv
- python312Packages.mmengine

  :x: 18 packages failed to build:

- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 23 packages built:

- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core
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

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- dbx
- khoj
- python312Packages.mmcv
- python312Packages.mmengine

  :x: 18 packages failed to build:

- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-huggingface
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.mlflow
- python313Packages.sagemaker-mlflow

  :white_check_mark: 23 packages built:

- mlflow-server
- open-webui
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core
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
