From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: unmark darwin as broken
Date: Sun, 19 Jan 2025 13:03:32 +0000
Message-ID: <374911.c2600851783@nixpkgs.nixlore.dev>
In-Reply-To: <374911@nixpkgs.nixlore.dev>
References: <374911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374911#issuecomment-2600851783
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374911`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- private-gpt
- python312Packages.private-gpt
- python312Packages.textnets <https://gist.github.com/natsukium/849b9413960056214a283fe883e6722d>
- python313Packages.k-diffusion
- tts

  :white_check_mark: 46 packages built:

- python312Packages.dalle-mini
- python312Packages.fastai
- python312Packages.k-diffusion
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
- python312Packages.skrl
- python312Packages.spacy
- python312Packages.spacy-loggers
- python312Packages.spacy-lookups-data
- python312Packages.spacy-transformers
- python312Packages.textacy
- python312Packages.wandb
- python313Packages.skrl
- python313Packages.spacy-loggers
- python313Packages.wandb
