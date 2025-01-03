From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jiter: 0.6.1 -> 0.8.2
Date: Fri, 03 Jan 2025 11:35:17 +0000
Message-ID: <370539.c2569088660@nixpkgs.nixlore.dev>
In-Reply-To: <370539@nixpkgs.nixlore.dev>
References: <370539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370539#issuecomment-2569088660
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

  :x: 49 packages failed to build:

- openllm
- private-gpt
- python312Packages.guidance <https://gist.github.com/natsukium/68bd743570a2fb4a8a72c0610a9a263d>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/507dbfc1d40f60714eed0d4f0486f11b>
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
- python312Packages.private-gpt
- python312Packages.sagemaker <https://gist.github.com/natsukium/0c569aac11714d6f8b31327ee6b70082>
- python313Packages.anthropic <https://gist.github.com/natsukium/3dc25233add25d5738705a9da188c5d4>
- python313Packages.fnllm
- python313Packages.instructor
- python313Packages.langsmith
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-gguf
- python313Packages.llmx
- python313Packages.open-interpreter
- python313Packages.openai <https://gist.github.com/natsukium/b6baeef9f4b4113012412e6a43507677>

  :white_check_mark: 52 packages built:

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
- python312Packages.llm-gguf
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python312Packages.txtai
- python313Packages.jiter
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

  :x: 87 packages failed to build:

- aider-chat
- chatblade
- checkov
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- mlflow-server
- open-interpreter (python312Packages.open-interpreter)
- openai <https://gist.github.com/natsukium/5440bf48a7ac7829c333ecbfd94aff23> (python312Packages.openai)
- openllm
- pentestgpt
- python312Packages.databricks-sdk
- python312Packages.fnllm
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.lacuscore
- python312Packages.langchain
- python312Packages.langchain-aws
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
- python312Packages.llm-gguf
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.sagemaker
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python312Packages.txtai
- python313Packages.anthropic <https://gist.github.com/natsukium/fd26255ddd283b0eb1b903a3fb2696f1>
- python313Packages.fnllm
- python313Packages.instructor
- python313Packages.langsmith
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llm-gguf
- python313Packages.llmx
- python313Packages.open-interpreter
- python313Packages.openai <https://gist.github.com/natsukium/6e071b12ea6e9d0288ebb7bc34c90ff3>
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.anthropic
- home-assistant-component-tests.openai_conversation
- python312Packages.anthropic
- python312Packages.jiter
- python313Packages.jiter

---
### `x86_64-darwin`

  :fast_forward: 12 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- dbx
- khoj
- open-interpreter
- open-webui
- private-gpt
- python312Packages.langchain-huggingface
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.open-interpreter
- python312Packages.private-gpt
- python312Packages.txtai
- python313Packages.open-interpreter

  :x: 45 packages failed to build:

- openllm
- python312Packages.guidance <https://gist.github.com/natsukium/afd95c7b0dcf6a2af455b272963b9d56>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/6f928b7b6c7b2dc59873474442a4317c>
- python312Packages.langchain-chroma
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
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
- python312Packages.sagemaker <https://gist.github.com/natsukium/8af59f998c43f8d08a1b804b082d1f27>
- python313Packages.anthropic <https://gist.github.com/natsukium/ecf54cd6bb2a5c449faa9e3dba58bc41>
- python313Packages.fnllm
- python313Packages.instructor
- python313Packages.langsmith
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llmx
- python313Packages.openai <https://gist.github.com/natsukium/64950b692e46751b2e1d584762037d1c>

  :white_check_mark: 42 packages built:

- aider-chat
- chatblade
- checkov
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- mlflow-server
- openai (python312Packages.openai)
- pentestgpt
- python312Packages.anthropic
- python312Packages.databricks-sdk
- python312Packages.fnllm
- python312Packages.instructor
- python312Packages.jiter
- python312Packages.lacuscore
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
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
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.mlflow
- python312Packages.sagemaker-mlflow
- python312Packages.speechrecognition
- python313Packages.jiter
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim

---
### `aarch64-darwin`

  :fast_forward: 41 packages marked as broken and skipped:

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
- python312Packages.open-interpreter
- python312Packages.private-gpt
- python313Packages.open-interpreter

  :x: 19 packages failed to build:

- mlflow-server
- open-webui
- openllm
- python312Packages.databricks-sdk <https://gist.github.com/natsukium/2363e11726bbf3411ad0b6b914b5e736>
- python312Packages.guidance <https://gist.github.com/natsukium/ac6100a514d9dfc54ed4e707e16ad1ea>
- python312Packages.langchain-aws <https://gist.github.com/natsukium/85b8746bcca6261789f781a98ea0278f>
- python312Packages.langchain-chroma
- python312Packages.mlflow
- python312Packages.sagemaker
- python312Packages.sagemaker-mlflow
- python312Packages.txtai
- python313Packages.anthropic <https://gist.github.com/natsukium/130f979d6d6c63f7708f637d2532e060>
- python313Packages.fnllm
- python313Packages.instructor
- python313Packages.langsmith
- python313Packages.litellm
- python313Packages.llm
- python313Packages.llmx
- python313Packages.openai <https://gist.github.com/natsukium/71d579023b5b39747c61f4a0d36e72c8>

  :white_check_mark: 39 packages built:

- aider-chat
- chatblade
- checkov
- imaginer
- lacus
- llm (python312Packages.llm)
- mealie
- openai (python312Packages.openai)
- pentestgpt
- python312Packages.anthropic
- python312Packages.fnllm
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
- python312Packages.llmx
- python312Packages.markitdown
- python312Packages.speechrecognition
- python313Packages.jiter
- shell-genie
- shell-gpt
- sploitscan
- vimPlugins.aider-nvim
