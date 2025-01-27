From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.59.9 -> 1.61.1
Date: Mon, 27 Jan 2025 23:03:19 +0000
Message-ID: <377391.c2617080476@nixpkgs.nixlore.dev>
In-Reply-To: <377391@nixpkgs.nixlore.dev>
References: <377391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377391#issuecomment-2617080476
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377391`

---
### `x86_64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- dbx
- dbx.dist
- khoj
- khoj.dist
- open-interpreter
- open-interpreter.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist

  :x: 114 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

  :white_check_mark: 100 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat.dist (python312Packages.aider-chat.dist)
- chatblade
- chatblade.dist
- checkov
- checkov.dist
- imaginer
- lacus
- lacus.dist
- llm (python312Packages.llm)
- llm.dist (python312Packages.llm.dist)
- mealie
- mealie.dist
- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- openai (python312Packages.openai)
- openai.dist (python312Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.fnllm
- python312Packages.fnllm.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langgraph-checkpoint-sqlite.dist
- python312Packages.langgraph-checkpoint.dist
- python312Packages.langgraph.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.llm-cmd
- python312Packages.llm-cmd.dist
- python312Packages.llm-ollama
- python312Packages.llm-ollama.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python313Packages.fnllm
- python313Packages.fnllm.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llm
- python313Packages.llm-cmd
- python313Packages.llm-cmd.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist
- python313Packages.llm.dist
- python313Packages.openai
- python313Packages.openai.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
- sploitscan
- sploitscan.dist
- vimPlugins.aider-nvim
