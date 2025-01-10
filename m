From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jiter: 0.6.1 -> 0.8.2
Date: Fri, 10 Jan 2025 21:53:33 +0000
Message-ID: <370539.c2584401093@nixpkgs.nixlore.dev>
In-Reply-To: <370539@nixpkgs.nixlore.dev>
References: <370539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370539#issuecomment-2584401093
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370539`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- dbx
- khoj
- python312Packages.vllm

  :x: 7 packages failed to build:

- private-gpt
- python312Packages.langchain-aws <https://gist.github.com/natsukium/073c719904f6d3868d90b15f8fa6683b>
- python312Packages.private-gpt
- python313Packages.instructor <https://gist.github.com/natsukium/051cc6d7ab097bc2f677f25c499d9a39>
- python313Packages.langsmith
- python313Packages.llmx
- python313Packages.open-interpreter

  :white_check_mark: 96 packages built:

- aider-chat
- chatblade
- checkov
- home-assistant-component-tests.anthropic
- home-assistant-component-tests.openai_conversation
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- mlflow-server
- open-interpreter (python312Packages.open-interpreter)
- open-webui
- openai (python312Packages.openai)
- pentestgpt
- python312Packages.anthropic
- python312Packages.databricks-sdk
- python312Packages.fnllm
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.lacuscore
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-chroma
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.llm-cmd
- python312Packages.llm-gguf
- python312Packages.llm-ollama
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python312Packages.txtai
- python313Packages.anthropic
- python313Packages.fnllm
- python313Packages.jiter
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-cmd
- python313Packages.llm-gguf
- python313Packages.llm-ollama
- python313Packages.openai
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim

---
### `aarch64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- dbx
- khoj
- private-gpt
- python312Packages.langchain-chroma
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.private-gpt

  :x: 36 packages failed to build:

- python312Packages.langchain-aws <https://gist.github.com/natsukium/e6b56aeb23f2ca05678979c9bc9da058>
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.txtai <https://gist.github.com/natsukium/046b9e474b81ab1c1897dcbae0c4217b>
- python313Packages.instructor <https://gist.github.com/natsukium/831413dd6d7431389a685fb18d0088d4>
- python313Packages.langsmith
- python313Packages.llmx
- python313Packages.open-interpreter

  :white_check_mark: 58 packages built:

- aider-chat
- chatblade
- checkov
- home-assistant-component-tests.anthropic
- home-assistant-component-tests.openai_conversation
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- mlflow-server
- open-interpreter (python312Packages.open-interpreter)
- openai (python312Packages.openai)
- pentestgpt
- python312Packages.anthropic
- python312Packages.databricks-sdk
- python312Packages.fnllm
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.lacuscore
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llm-cmd
- python312Packages.llm-gguf
- python312Packages.llm-ollama
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python313Packages.anthropic
- python313Packages.fnllm
- python313Packages.jiter
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-cmd
- python313Packages.llm-gguf
- python313Packages.llm-ollama
- python313Packages.openai
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- dbx
- khoj
- open-interpreter
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.open-interpreter
- python313Packages.open-interpreter

  :x: 84 packages failed to build:

- aider-chat
- chatblade
- checkov
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- mlflow-server
- open-webui
- openai <https://gist.github.com/natsukium/8a6e8615e3cc34562bc4cf3d603ea446> (python312Packages.openai)
- pentestgpt
- private-gpt
- python312Packages.databricks-sdk
- python312Packages.fnllm
- python312Packages.instructor
- python312Packages.lacuscore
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
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.llm-cmd
- python312Packages.llm-ollama
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.private-gpt
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python312Packages.txtai
- python313Packages.instructor <https://gist.github.com/natsukium/2fd79bf02814c2a16dceb02198754aa5>
- python313Packages.langsmith
- python313Packages.llmx
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim

  :white_check_mark: 11 packages built:

- python312Packages.anthropic
- python312Packages.guidance
- python312Packages.jiter
- python313Packages.anthropic
- python313Packages.fnllm
- python313Packages.jiter
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-cmd
- python313Packages.llm-ollama
- python313Packages.openai

---
### `aarch64-darwin`

  :fast_forward: 43 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- dbx
- khoj
- open-interpreter
- private-gpt
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.open-interpreter
- python312Packages.private-gpt
- python313Packages.open-interpreter

  :x: 16 packages failed to build:

- aider-chat
- lacus
- mlflow-server
- open-webui
- python312Packages.databricks-sdk <https://gist.github.com/natsukium/f483bdf5d8d82a00ed422274ceb45b01>
- python312Packages.lacuscore
- python312Packages.langchain-aws <https://gist.github.com/natsukium/4368790faf6c5532c852c3183e79d261>
- python312Packages.langchain-chroma
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.sagemaker-mlflow
- python312Packages.txtai
- python313Packages.instructor <https://gist.github.com/natsukium/f42b9e967f74ca8017b433441b843c2c>
- python313Packages.langsmith
- python313Packages.llmx
- vimPlugins.aider-nvim

  :white_check_mark: 44 packages built:

- chatblade
- checkov
- imaginer
- llm (python312Packages.llm)
- mealie
- openai (python312Packages.openai)
- pentestgpt
- python312Packages.anthropic
- python312Packages.fnllm
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-ollama
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llm-cmd
- python312Packages.llm-ollama
- python312Packages.llmx
- python312Packages.speechrecognition
- python313Packages.anthropic
- python313Packages.fnllm
- python313Packages.jiter
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-cmd
- python313Packages.llm-ollama
- python313Packages.openai
- shell-genie
- shell-gpt
- sploitscan
