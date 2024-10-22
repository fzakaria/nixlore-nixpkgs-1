From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.51.0 -> 1.52.1
Date: Tue, 22 Oct 2024 01:04:46 +0000
Message-ID: <350276.c2428008057@nixpkgs.nixlore.dev>
In-Reply-To: <350276@nixpkgs.nixlore.dev>
References: <350276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350276#issuecomment-2428008057
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 350276`

---
### `aarch64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- open-webui
- open-webui.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  :x: 73 packages failed to build:

- aider-chat
- aider-chat.dist
- openllm
- openllm.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.langchain-aws
- python311Packages.langchain-aws.dist
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-agent-openai.dist
- python311Packages.llama-index-core
- python311Packages.llama-index-core.dist
- python311Packages.llama-index-embeddings-gemini
- python311Packages.llama-index-embeddings-gemini.dist
- python311Packages.llama-index-embeddings-google
- python311Packages.llama-index-embeddings-google.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.llama-index-embeddings-ollama
- python311Packages.llama-index-embeddings-ollama.dist
- python311Packages.llama-index-embeddings-openai
- python311Packages.llama-index-embeddings-openai.dist
- python311Packages.llama-index-graph-stores-nebula
- python311Packages.llama-index-graph-stores-nebula.dist
- python311Packages.llama-index-graph-stores-neo4j
- python311Packages.llama-index-graph-stores-neo4j.dist
- python311Packages.llama-index-graph-stores-neptune
- python311Packages.llama-index-graph-stores-neptune.dist
- python311Packages.llama-index-indices-managed-llama-cloud
- python311Packages.llama-index-indices-managed-llama-cloud.dist
- python311Packages.llama-index-legacy
- python311Packages.llama-index-legacy.dist
- python311Packages.llama-index-llms-ollama
- python311Packages.llama-index-llms-ollama.dist
- python311Packages.llama-index-llms-openai
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-llms-openai-like.dist
- python311Packages.llama-index-llms-openai.dist
- python311Packages.llama-index-multi-modal-llms-openai
- python311Packages.llama-index-multi-modal-llms-openai.dist
- python311Packages.llama-index-program-openai
- python311Packages.llama-index-program-openai.dist
- python311Packages.llama-index-question-gen-openai
- python311Packages.llama-index-question-gen-openai.dist
- python311Packages.llama-index-readers-database
- python311Packages.llama-index-readers-database.dist
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-json.dist
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-llama-parse.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-twitter.dist
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-txtai.dist
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-readers-weather.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python312Packages.graphrag
- python312Packages.graphrag.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- vimPlugins.aider-nvim

  :white_check_mark: 104 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- home-assistant-component-tests.openai_conversation
- imaginer
- llm (python312Packages.llm)
- llm.dist (python312Packages.llm.dist)
- mealie
- mealie.dist
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- openai (python312Packages.openai)
- openai.dist (python312Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-azure-dynamic-sessions.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.langchain-mongodb
- python311Packages.langchain-mongodb.dist
- python311Packages.langchain-ollama
- python311Packages.langchain-ollama.dist
- python311Packages.langchain-openai
- python311Packages.langchain-openai.dist
- python311Packages.langchain-standard-tests
- python311Packages.langchain-standard-tests.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langgraph
- python311Packages.langgraph-checkpoint
- python311Packages.langgraph-checkpoint-postgres
- python311Packages.langgraph-checkpoint-postgres.dist
- python311Packages.langgraph-checkpoint-sqlite
- python311Packages.langgraph-checkpoint-sqlite.dist
- python311Packages.langgraph-checkpoint.dist
- python311Packages.langgraph.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.llm
- python311Packages.llm.dist
- python311Packages.llmx
- python311Packages.llmx.dist
- python311Packages.open-interpreter
- python311Packages.open-interpreter.dist
- python311Packages.openai
- python311Packages.openai.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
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
- python312Packages.langchain-standard-tests
- python312Packages.langchain-standard-tests.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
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
- python312Packages.llmx
- python312Packages.llmx.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
- sploitscan
- sploitscan.dist
