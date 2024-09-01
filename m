From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.42.0 -> 1.43.0
Date: Sun, 01 Sep 2024 04:59:07 +0000
Message-ID: <338241.c2323168304@nixpkgs.nixlore.dev>
In-Reply-To: <338241@nixpkgs.nixlore.dev>
References: <338241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338241#issuecomment-2323168304
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 338241` at bf364e5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- khoj

  9 packages failed to build:

- open-webui
- python311Packages.langchain-chroma
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.private-gpt
- python311Packages.vllm <https://gist.github.com/natsukium/0cd1ab73b49f89f2c8e33ee1304120ad>
- python312Packages.langchain-chroma
- python312Packages.vllm <https://gist.github.com/natsukium/5c21d710bc66ef42b9faff6564ba2ad2>

  87 packages built successfully:

- aider-chat
- chatblade
- checkov
- home-assistant-component-tests.openai_conversation
- imaginer
- llm (python312Packages.llm)
- mealie
- open-interpreter (python312Packages.open-interpreter)
- openai (python312Packages.openai)
- openllm
- pentestgpt
- python311Packages.graphrag
- python311Packages.guidance
- python311Packages.instructor
- python311Packages.langchain
- python311Packages.langchain-aws
- python311Packages.langchain-azure-dynamic-sessions
- python311Packages.langchain-community
- python311Packages.langchain-core
- python311Packages.langchain-huggingface
- python311Packages.langchain-mongodb
- python311Packages.langchain-openai
- python311Packages.langchain-standard-tests
- python311Packages.langchain-text-splitters
- python311Packages.langgraph
- python311Packages.langgraph-checkpoint
- python311Packages.langgraph-checkpoint-postgres
- python311Packages.langgraph-checkpoint-sqlite
- python311Packages.langsmith
- python311Packages.litellm
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-core
- python311Packages.llama-index-embeddings-gemini
- python311Packages.llama-index-embeddings-google
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-ollama
- python311Packages.llama-index-embeddings-openai
- python311Packages.llama-index-graph-stores-nebula
- python311Packages.llama-index-graph-stores-neo4j
- python311Packages.llama-index-graph-stores-neptune
- python311Packages.llama-index-indices-managed-llama-cloud
- python311Packages.llama-index-legacy
- python311Packages.llama-index-llms-ollama
- python311Packages.llama-index-llms-openai
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-multi-modal-llms-openai
- python311Packages.llama-index-program-openai
- python311Packages.llama-index-question-gen-openai
- python311Packages.llama-index-readers-database
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-json
- python311Packages.llama-index-readers-llama-parse
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-twitter
- python311Packages.llama-index-readers-txtai
- python311Packages.llama-index-readers-weather
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-parse
- python311Packages.llm
- python311Packages.llmx
- python311Packages.open-interpreter
- python311Packages.openai
- python312Packages.graphrag
- python312Packages.guidance
- python312Packages.instructor
- python312Packages.langchain
- python312Packages.langchain-aws
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-huggingface
- python312Packages.langchain-mongodb
- python312Packages.langchain-openai
- python312Packages.langchain-standard-tests
- python312Packages.langchain-text-splitters
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-sqlite
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llmx
- shell-genie
- shell-gpt
- sploitscan
