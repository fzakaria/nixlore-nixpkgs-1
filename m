From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keras: 3.4.0 -> 3.4.1
Date: Tue, 02 Jul 2024 10:37:14 +0000
Message-ID: <322747.c2202695101@nixpkgs.nixlore.dev>
In-Reply-To: <322747@nixpkgs.nixlore.dev>
References: <322747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322747#issuecomment-2202695101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 322747` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.treex
- python311Packages.treex.dist
- python311Packages.trfl
- python311Packages.trfl.dist
- tts
- tts.dist

  94 packages failed to build:

- private-gpt
- private-gpt.dist
- python311Packages.clarifai
- python311Packages.clarifai.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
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
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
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

  20 packages built:

- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.keras
- python311Packages.keras.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
