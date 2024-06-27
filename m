From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xyzservices: 2024.4.0 -> 2024.6.0
Date: Thu, 27 Jun 2024 16:28:36 +0000
Message-ID: <318573.c2195169063@nixpkgs.nixlore.dev>
In-Reply-To: <318573@nixpkgs.nixlore.dev>
References: <318573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318573#issuecomment-2195169063
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318573` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- tts
- tts.dist

  8 packages failed to build:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.skrl
- python311Packages.skrl.dist

  122 packages built:

- private-gpt
- private-gpt.dist
- python311Packages.bokeh
- python311Packages.bokeh.dist
- python311Packages.clarifai
- python311Packages.clarifai.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.holoviews
- python311Packages.holoviews.dist
- python311Packages.hvplot
- python311Packages.hvplot.dist
- python311Packages.intake
- python311Packages.intake.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.livelossplot
- python311Packages.livelossplot.dist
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
- python311Packages.nbsmoke
- python311Packages.nbsmoke.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.panel
- python311Packages.panel.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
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
- python311Packages.xyzservices
- python311Packages.xyzservices.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.xyzservices
- python312Packages.xyzservices.dist
