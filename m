From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moviepy: replace youtube-dl with yt-dlp
Date: Thu, 25 Jul 2024 02:59:15 +0000
Message-ID: <329762.c2249265927@nixpkgs.nixlore.dev>
In-Reply-To: <329762@nixpkgs.nixlore.dev>
References: <329762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329762#issuecomment-2249265927
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329762` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  4 packages failed to build:

- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist

  112 packages built:

- backgroundremover
- backgroundremover.dist
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python311Packages.ale-py
- python311Packages.ale-py.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.llama-index
- python311Packages.llama-index-agent-openai
- python311Packages.llama-index-agent-openai.dist
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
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
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index-vector-stores-google
- python311Packages.llama-index-vector-stores-google.dist
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.llama-index-vector-stores-qdrant
- python311Packages.llama-index-vector-stores-qdrant.dist
- python311Packages.llama-index.dist
- python311Packages.llama-parse
- python311Packages.llama-parse.dist
- python311Packages.minari
- python311Packages.minari.dist
- python311Packages.moviepy
- python311Packages.moviepy.dist
- python311Packages.pettingzoo
- python311Packages.pettingzoo.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
