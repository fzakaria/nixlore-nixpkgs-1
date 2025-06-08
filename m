From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sun, 08 Jun 2025 20:47:03 +0000
Message-ID: <409698.c2954269661@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-2954269661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409698`
Commit: `47a6b5377b956c24d8a02047e6fd36dcb8c61a54`

---
### `x86_64-linux`

  :x: 309 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- newelle
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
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
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- rembg
- rembg.dist
- tts
- tts.dist

  :white_check_mark: 48 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- mycli
- mycli.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pytest-reraise
- python312Packages.pytest-reraise.dist
- python312Packages.sqlframe
- python312Packages.sqlframe.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.duckdb
- python313Packages.duckdb.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytest-reraise
- python313Packages.pytest-reraise.dist
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- vimPlugins.nvim-dbee

---
### `aarch64-linux`

  :x: 287 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- newelle
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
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
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- tts
- tts.dist

  :white_check_mark: 48 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- mycli
- mycli.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pytest-reraise
- python312Packages.pytest-reraise.dist
- python312Packages.sqlframe
- python312Packages.sqlframe.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.duckdb
- python313Packages.duckdb.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pytest-reraise
- python313Packages.pytest-reraise.dist
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- vimPlugins.nvim-dbee

---

Error logs: `x86_64-linux`

python312Packages.duckdb-engine
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================ Hypothesis Statistics =============================
duckdb_engine/tests/test_basic.py::test_simple_string:

  - during generate phase (4.57 seconds):
    - Typical runtimes: ~ 40-65 ms, of which < 1ms in data generation
    - 100 passing examples, 0 failing examples, 1 invalid examples
    - Events:
      * 0.99%, invalid because: failed to satisfy assume() in test_simple_string (line 153)

  - Stopped because settings.max_examples=100

=========================== short test summary info ============================
FAILED duckdb_engine/tests/test_basic.py::test_get_columns - sqlalchemy.exc.NoSuchTableError: t1
FAILED duckdb_engine/tests/test_basic.py::test_get_foreign_keys - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
FAILED duckdb_engine/tests/test_basic.py::test_get_check_constraints - NotImplementedError
FAILED duckdb_engine/tests/test_basic.py::test_get_unique_constraints - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
==== 4 failed, 34 passed, 35 skipped, 5 deselected, 107 warnings in 10.55s =====</pre>

python312Packages.ibis-framework
<pre>/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ibis/backends/duckdb/__init__.py:321: in _safe_raw_sql
    yield self.raw_sql(*args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ibis.backends.duckdb.Backend object at 0x7fff1087e4e0>
query = 'DESCRIBE SELECT\n  CASE\n    WHEN pmc = 0\n    THEN NULL\n    ELSE CAST(amc AS DECIMAL(15, 4)) / CAST(pmc AS DECIMAL(...cs.hd_dep_count = 6\n    AND web_page.wp_char_count BETWEEN 5000 AND 5200\n) AS pt\nORDER BY\n  am_pm_ratio\nLIMIT 100'
kwargs = {}

    def raw_sql(self, query: str | sg.Expression, **kwargs: Any) -> Any:
        with contextlib.suppress(AttributeError):
            query = query.sql(dialect=self.name)
>       return self.con.execute(query, **kwargs)
E       duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"

ibis/backends/duckdb/__init__.py:93: ParserException
=========================== short test summary info ============================
FAILED ibis/backends/tests/tpc/ds/test_queries.py::test_90[duckdb] - duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"
= 1 failed, 7758 passed, 242 skipped, 637 xfailed, 2 xpassed in 71.58s (0:01:11) =</pre>

python313Packages.duckdb-engine
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================ Hypothesis Statistics =============================
duckdb_engine/tests/test_basic.py::test_simple_string:

  - during generate phase (5.21 seconds):
    - Typical runtimes: ~ 41-64 ms, of which < 1ms in data generation
    - 100 passing examples, 0 failing examples, 1 invalid examples
    - Events:
      * 0.99%, invalid because: failed to satisfy assume() in test_simple_string (line 153)

  - Stopped because settings.max_examples=100

=========================== short test summary info ============================
FAILED duckdb_engine/tests/test_basic.py::test_get_columns - sqlalchemy.exc.NoSuchTableError: t1
FAILED duckdb_engine/tests/test_basic.py::test_get_foreign_keys - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
FAILED duckdb_engine/tests/test_basic.py::test_get_check_constraints - NotImplementedError
FAILED duckdb_engine/tests/test_basic.py::test_get_unique_constraints - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
==== 4 failed, 34 passed, 35 skipped, 5 deselected, 107 warnings in 11.71s =====</pre>

python313Packages.ibis-framework
<pre>/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/contextlib.py:141: in __enter__
    return next(self.gen)
ibis/backends/duckdb/__init__.py:321: in _safe_raw_sql
    yield self.raw_sql(*args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ibis.backends.duckdb.Backend object at 0x7fff0fb6bd90>
query = 'DESCRIBE SELECT\n  CASE\n    WHEN pmc = 0\n    THEN NULL\n    ELSE CAST(amc AS DECIMAL(15, 4)) / CAST(pmc AS DECIMAL(...cs.hd_dep_count = 6\n    AND web_page.wp_char_count BETWEEN 5000 AND 5200\n) AS pt\nORDER BY\n  am_pm_ratio\nLIMIT 100'
kwargs = {}

    def raw_sql(self, query: str | sg.Expression, **kwargs: Any) -> Any:
        with contextlib.suppress(AttributeError):
            query = query.sql(dialect=self.name)
>       return self.con.execute(query, **kwargs)
E       duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"

ibis/backends/duckdb/__init__.py:93: ParserException
=========================== short test summary info ============================
FAILED ibis/backends/tests/tpc/ds/test_queries.py::test_90[duckdb] - duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"
= 1 failed, 7762 passed, 242 skipped, 637 xfailed, 2 xpassed in 79.32s (0:01:19) =</pre>

---

Error logs: `aarch64-linux`

python312Packages.duckdb-engine
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================ Hypothesis Statistics =============================
duckdb_engine/tests/test_basic.py::test_simple_string:

  - during generate phase (7.78 seconds):
    - Typical runtimes: ~ 65-127 ms, of which < 1ms in data generation
    - 100 passing examples, 0 failing examples, 1 invalid examples
    - Events:
      * 0.99%, invalid because: failed to satisfy assume() in test_simple_string (line 153)

  - Stopped because settings.max_examples=100

=========================== short test summary info ============================
FAILED duckdb_engine/tests/test_basic.py::test_get_columns - sqlalchemy.exc.NoSuchTableError: t1
FAILED duckdb_engine/tests/test_basic.py::test_get_foreign_keys - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
FAILED duckdb_engine/tests/test_basic.py::test_get_check_constraints - NotImplementedError
FAILED duckdb_engine/tests/test_basic.py::test_get_unique_constraints - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
==== 4 failed, 34 passed, 35 skipped, 5 deselected, 107 warnings in 16.50s =====</pre>

python312Packages.ibis-framework
<pre>/nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10/lib/python3.12/contextlib.py:137: in __enter__
    return next(self.gen)
ibis/backends/duckdb/__init__.py:321: in _safe_raw_sql
    yield self.raw_sql(*args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ibis.backends.duckdb.Backend object at 0xffff5556f410>
query = 'DESCRIBE SELECT\n  CASE\n    WHEN pmc = 0\n    THEN NULL\n    ELSE CAST(amc AS DECIMAL(15, 4)) / CAST(pmc AS DECIMAL(...cs.hd_dep_count = 6\n    AND web_page.wp_char_count BETWEEN 5000 AND 5200\n) AS pt\nORDER BY\n  am_pm_ratio\nLIMIT 100'
kwargs = {}

    def raw_sql(self, query: str | sg.Expression, **kwargs: Any) -> Any:
        with contextlib.suppress(AttributeError):
            query = query.sql(dialect=self.name)
>       return self.con.execute(query, **kwargs)
E       duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"

ibis/backends/duckdb/__init__.py:93: ParserException
=========================== short test summary info ============================
FAILED ibis/backends/tests/tpc/ds/test_queries.py::test_90[duckdb] - duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"
= 1 failed, 7758 passed, 242 skipped, 637 xfailed, 2 xpassed in 91.41s (0:01:31) =</pre>

python313Packages.duckdb-engine
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================ Hypothesis Statistics =============================
duckdb_engine/tests/test_basic.py::test_simple_string:

  - during generate phase (7.37 seconds):
    - Typical runtimes: ~ 64-73 ms, of which < 1ms in data generation
    - 100 passing examples, 0 failing examples, 1 invalid examples
    - Events:
      * 0.99%, invalid because: failed to satisfy assume() in test_simple_string (line 153)

  - Stopped because settings.max_examples=100

=========================== short test summary info ============================
FAILED duckdb_engine/tests/test_basic.py::test_get_columns - sqlalchemy.exc.NoSuchTableError: t1
FAILED duckdb_engine/tests/test_basic.py::test_get_foreign_keys - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
FAILED duckdb_engine/tests/test_basic.py::test_get_check_constraints - NotImplementedError
FAILED duckdb_engine/tests/test_basic.py::test_get_unique_constraints - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
==== 4 failed, 34 passed, 35 skipped, 5 deselected, 107 warnings in 16.66s =====</pre>

python313Packages.ibis-framework
<pre>/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/lib/python3.13/contextlib.py:141: in __enter__
    return next(self.gen)
ibis/backends/duckdb/__init__.py:321: in _safe_raw_sql
    yield self.raw_sql(*args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ibis.backends.duckdb.Backend object at 0xffff55313c50>
query = 'DESCRIBE SELECT\n  CASE\n    WHEN pmc = 0\n    THEN NULL\n    ELSE CAST(amc AS DECIMAL(15, 4)) / CAST(pmc AS DECIMAL(...cs.hd_dep_count = 6\n    AND web_page.wp_char_count BETWEEN 5000 AND 5200\n) AS pt\nORDER BY\n  am_pm_ratio\nLIMIT 100'
kwargs = {}

    def raw_sql(self, query: str | sg.Expression, **kwargs: Any) -> Any:
        with contextlib.suppress(AttributeError):
            query = query.sql(dialect=self.name)
>       return self.con.execute(query, **kwargs)
E       duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"

ibis/backends/duckdb/__init__.py:93: ParserException
=========================== short test summary info ============================
FAILED ibis/backends/tests/tpc/ds/test_queries.py::test_90[duckdb] - duckdb.duckdb.ParserException: Parser Error: syntax error at or near "AT"
= 1 failed, 7762 passed, 242 skipped, 637 xfailed, 2 xpassed in 102.93s (0:01:42) =</pre>
