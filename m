From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 3.0.3 -> 3.1.5
Date: Wed, 16 Jul 2025 08:22:46 +0000
Message-ID: <415594.c3077511973@nixpkgs.nixlore.dev>
In-Reply-To: <415594@nixpkgs.nixlore.dev>
References: <415594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415594#issuecomment-3077511973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415594`
Commit: `2f8942290ff480f71ded3cd953d5c5f7272789f5`

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- azure-cli-extensions.confcom
- azure-cli-extensions.confcom.dist
- harlequin
- harlequin.dist
- picosnitch
- picosnitch.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist

  :x: 80 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- dragonflydb
- napalm
- napalm.dist
- private-gpt
- private-gpt.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.deltalake
- python312Packages.deltalake.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.deltalake
- python313Packages.deltalake.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- supergee

  :white_check_mark: 668 packages built:

- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- apkleaks
- apkleaks.dist
- appdaemon
- appdaemon.dist
- art
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- dash-mpd-cli
- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- deepdiff (python313Packages.deepdiff)
- deepdiff.dist (python313Packages.deepdiff.dist)
- deeptools
- deeptools.dist
- evcxr
- flattenReferencesGraph
- flattenReferencesGraph.dist
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- grimblast
- hdrop
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- hp2p
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- kazumi
- kazumi.debug
- kazumi.pubcache
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- mimalloc
- mimalloc.dev
- mold
- mold-wrapped
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- multiqc
- multiqc.dist
- newelle
- nwg-panel
- nwg-panel.dist
- oneanime
- oneanime.debug
- oneanime.pubcache
- openscad-unstable
- peering-manager
- pianotrans
- pianotrans.dist
- pitivi
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- prowler
- prowler.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.atsim-potentials
- python312Packages.atsim-potentials.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coinmetrics-api-client
- python312Packages.coinmetrics-api-client.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.deepdiff
- python312Packages.deepdiff.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastexcel
- python312Packages.fastexcel.dist
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.librosa
- python312Packages.librosa.dist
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
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optuna
- python312Packages.optuna.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.polars
- python312Packages.polars.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pylitterbot
- python312Packages.pylitterbot.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-shared-session-scope
- python312Packages.pytest-shared-session-scope.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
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
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.ttp
- python312Packages.ttp.dist
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.coinmetrics-api-client
- python313Packages.coinmetrics-api-client.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.librosa
- python313Packages.librosa.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.napalm
- python313Packages.napalm.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.polars
- python313Packages.polars.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pylitterbot
- python313Packages.pylitterbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-shared-session-scope
- python313Packages.pytest-shared-session-scope.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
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
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- shaka-packager
- skytemple
- skytemple.dist
- sublime-music
- sublime-music.dist
- sv-lang
- tests.devShellTools.nixos
- theharvester
- theharvester.dist
- universal-android-debloater
- veridian
- xdg-desktop-portal-hyprland

---

Error logs: `aarch64-linux`

beets
<pre>SKIPPED [1] test/test_importer.py:1295: write me
SKIPPED [1] test/test_library.py:455: unimplemented: #359
SKIPPED [1] test/test_library.py:466: unimplemented: #359
SKIPPED [1] test/test_m3ufile.py:119: win32
SKIPPED [1] test/test_m3ufile.py:71: win32
SKIPPED [1] test/test_ui.py:355: not yet implemented
SKIPPED [1] test/test_ui.py:1401: bash-completion script not found
SKIPPED [1] test/test_util.py:128: fs is case sensitive
SKIPPED [1] test/test_util.py:94: unimplemented: #359
XFAIL test/plugins/test_player.py::BPDControlTest::test_implements_control - reason:
XFAIL test/plugins/test_player.py::BPDQueueTest::test_implements_queue - reason:
XFAIL test/plugins/test_player.py::BPDDatabaseTest::test_implements_database - reason:
XFAIL test/plugins/test_player.py::BPDMountsTest::test_implements_mounts - reason:
XFAIL test/plugins/test_player.py::BPDStickerTest::test_implements_stickers - reason:
XFAIL test/plugins/test_player.py::BPDPartitionTest::test_implements_partitions - reason:
XFAIL test/plugins/test_player.py::BPDDeviceTest::test_implements_devices - reason:
XFAIL test/plugins/test_player.py::BPDReflectionTest::test_implements_reflection - reason:
XFAIL test/plugins/test_player.py::BPDPeersTest::test_implements_peers - reason:
FAILED test/plugins/test_embedart.py::EmbedartCliTest::test_reject_different_art - AssertionError: Image written is not /build/source/test/rsrc/abbey.jpg
= 1 failed, 1857 passed, 47 skipped, 9 xfailed, 73 warnings in 156.13s (0:02:36) =</pre>

beets-unstable
<pre>SKIPPED [1] test/test_importer.py:1295: write me
SKIPPED [1] test/test_library.py:455: unimplemented: #359
SKIPPED [1] test/test_library.py:466: unimplemented: #359
SKIPPED [1] test/test_m3ufile.py:119: win32
SKIPPED [1] test/test_m3ufile.py:71: win32
SKIPPED [1] test/test_ui.py:355: not yet implemented
SKIPPED [1] test/test_ui.py:1401: bash-completion script not found
SKIPPED [1] test/test_util.py:128: fs is case sensitive
SKIPPED [1] test/test_util.py:94: unimplemented: #359
XFAIL test/plugins/test_player.py::BPDControlTest::test_implements_control - reason:
XFAIL test/plugins/test_player.py::BPDQueueTest::test_implements_queue - reason:
XFAIL test/plugins/test_player.py::BPDDatabaseTest::test_implements_database - reason:
XFAIL test/plugins/test_player.py::BPDMountsTest::test_implements_mounts - reason:
XFAIL test/plugins/test_player.py::BPDStickerTest::test_implements_stickers - reason:
XFAIL test/plugins/test_player.py::BPDPartitionTest::test_implements_partitions - reason:
XFAIL test/plugins/test_player.py::BPDDeviceTest::test_implements_devices - reason:
XFAIL test/plugins/test_player.py::BPDReflectionTest::test_implements_reflection - reason:
XFAIL test/plugins/test_player.py::BPDPeersTest::test_implements_peers - reason:
FAILED test/plugins/test_embedart.py::EmbedartCliTest::test_reject_different_art - AssertionError: Image written is not /build/source/test/rsrc/abbey.jpg
= 1 failed, 1857 passed, 47 skipped, 9 xfailed, 73 warnings in 156.40s (0:02:36) =</pre>

dragonflydb
<pre>Hunk #21 succeeded at 1767 (offset 18 lines).
Hunk #22 succeeded at 1829 (offset 18 lines).
Hunk #23 succeeded at 1858 (offset 18 lines).
Hunk #24 FAILED at 1894.
Hunk #25 FAILED at 2241.
Hunk #26 FAILED at 2341.
Hunk #27 FAILED at 2657.
Hunk #28 FAILED at 2676.
20 out of 28 hunks FAILED -- saving rejects to file src/logging.cc.rej
patching file src/raw_logging.cc
Hunk #1 succeeded at 146 (offset 23 lines).
patching file src/utilities.cc
Hunk #1 FAILED at 141.
1 out of 1 hunk FAILED -- saving rejects to file src/utilities.cc.rej
patching file src/vlog_is_on.cc
Hunk #1 FAILED at 43.
Hunk #2 FAILED at 60.
Hunk #3 succeeded at 116 with fuzz 2 (offset -16 lines).
Hunk #4 succeeded at 149 (offset -16 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/vlog_is_on.cc.rej</pre>

python312Packages.deltalake
<pre>tests/test_writer.py::test_write_timestamp_ntz_on_table_with_features_not_enabled
  /build/deltalake-0.25.5/python/tests/test_writer.py:1738: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(tmp_path, data, mode="append", engine="pyarrow")

tests/test_writer.py::test_write_timestamp_ntz_on_table_with_features_not_enabled
  /build/deltalake-0.25.5/python/tests/test_writer.py:1751: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(

tests/test_writer.py::test_parse_stats_with_new_schema[pyarrow]
  /build/deltalake-0.25.5/python/tests/test_writer.py:1770: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(

tests/test_writer.py::test_write_structs
  /build/deltalake-0.25.5/python/tests/test_writer.py:2030: DeprecationWarning: large_dtypes is deprecated
    dt.merge(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_merge.py::test_merge - TypeError: DataFrame is not a valid input. Only PyArrow RecordBatchReader, ...
= 1 failed, 480 passed, 4 skipped, 42 deselected, 104 warnings in 112.96s (0:01:52) =</pre>

python312Packages.plopp
<pre>            action = ""

>       warnings.warn(
            f"{deprecated} {is_} deprecated and will be removed in {removed}{action}",
            DeprecationWarning,
            stacklevel=stacklevel,
        )
E       DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)

/nix/store/i234k0fav0mc04fhv6ri49q6vx9nblzx-python3.12-pillow-11.3.0/lib/python3.12/site-packages/PIL/_deprecate.py:68: DeprecationWarning
=========================== short test summary info ============================
SKIPPED [5] tests/plotting/plot_1d_test.py:24: Skipping because kaleido is not installed
SKIPPED [1] tests/plotting/plot_1d_test.py:353: Log scale with datetime not supported in plotly
SKIPPED [1] tests/plotting/plot_1d_test.py:368: Log scale with datetime not supported in plotly
SKIPPED [1] tests/plotting/plot_1d_test.py:383: Log scale with datetime not supported in plotly
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-static-True-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-static-False-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-interactive-True-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-interactive-False-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
============ 4 failed, 1045 passed, 8 skipped in 114.83s (0:01:54) =============</pre>

python312Packages.qcodes
<pre>6.81s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-False]
6.77s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-False]
6.53s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[MultiSetPointParam]
6.46s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-False-True]
6.20s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-True-True]
6.11s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-True]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2491 passed, 270 skipped, 6 xfailed in 337.19s (0:05:37) ======</pre>

python312Packages.skops
<pre>
skops/io/tests/test_persist.py::test_can_persist_fitted[ExtraTreesClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[ExtraTreesClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[RandomForestClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[RandomForestClassifier(n_estimators=5)]
  /nix/store/w5is2r7qlgmwj2l5yrwzslq50x8glhmy-python3.12-scikit-learn-1.6.1/lib/python3.12/site-packages/sklearn/ensemble/_forest.py:994: RuntimeWarning: divide by zero encountered in log
    return np.log(proba)

skops/io/tests/test_persist.py::test_can_persist_fitted[GraphicalLassoCV(alphas=[1,2],cv=3,max_iter=5)]
  /nix/store/mmmz9vfm3rarsqq9dy676x8zh8gsfs52-python3.12-numpy-2.3.1/lib/python3.12/site-packages/numpy/_core/_methods.py:190: RuntimeWarning: invalid value encountered in subtract
    x = asanyarray(arr - arrmean)

skops/io/tests/test_persist.py::test_can_persist_fitted[FunctionTransformer(func=<ufunc'sqrt'>,inverse_func=<ufunc'square'>)]
  /nix/store/w5is2r7qlgmwj2l5yrwzslq50x8glhmy-python3.12-scikit-learn-1.6.1/lib/python3.12/site-packages/sklearn/preprocessing/_function_transformer.py:387: RuntimeWarning: invalid value encountered in sqrt
    return func(X, **(kw_args if kw_args else {}))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/io/tests/test_persist.py::test_dump_and_load_with_file_wrapper - DeprecationWarning: scipy.optimize: The `disp` and `iprint` options of the ...
= 1 failed, 982 passed, 65 skipped, 3 deselected, 2 xfailed, 22 warnings in 115.07s (0:01:55) =</pre>

python313Packages.deltalake
<pre>tests/test_writer.py::test_write_timestamp_ntz_on_table_with_features_not_enabled
  /build/deltalake-0.25.5/python/tests/test_writer.py:1738: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(tmp_path, data, mode="append", engine="pyarrow")

tests/test_writer.py::test_write_timestamp_ntz_on_table_with_features_not_enabled
  /build/deltalake-0.25.5/python/tests/test_writer.py:1751: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(

tests/test_writer.py::test_parse_stats_with_new_schema[pyarrow]
  /build/deltalake-0.25.5/python/tests/test_writer.py:1770: DeprecationWarning: pyarrow engine is deprecated and will be removed in v1.0
    write_deltalake(

tests/test_writer.py::test_write_structs
  /build/deltalake-0.25.5/python/tests/test_writer.py:2030: DeprecationWarning: large_dtypes is deprecated
    dt.merge(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_merge.py::test_merge - TypeError: DataFrame is not a valid input. Only PyArrow RecordBatchReader, ...
= 1 failed, 480 passed, 4 skipped, 42 deselected, 104 warnings in 107.50s (0:01:47) =</pre>

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/67n20snpi0nlghmwmdz35anrp6dxdsv8-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/67n20snpi0nlghmwmdz35anrp6dxdsv8-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>

python313Packages.plopp
<pre>            action = ""

>       warnings.warn(
            f"{deprecated} {is_} deprecated and will be removed in {removed}{action}",
            DeprecationWarning,
            stacklevel=stacklevel,
        )
E       DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)

/nix/store/c1l9h7x35dnqjpqmvgqzii7bk9sm1858-python3.13-pillow-11.3.0/lib/python3.13/site-packages/PIL/_deprecate.py:68: DeprecationWarning
=========================== short test summary info ============================
SKIPPED [5] tests/plotting/plot_1d_test.py:24: Skipping because kaleido is not installed
SKIPPED [1] tests/plotting/plot_1d_test.py:353: Log scale with datetime not supported in plotly
SKIPPED [1] tests/plotting/plot_1d_test.py:368: Log scale with datetime not supported in plotly
SKIPPED [1] tests/plotting/plot_1d_test.py:383: Log scale with datetime not supported in plotly
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-static-True-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-static-False-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-interactive-True-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
FAILED tests/plotting/plot_2d_test.py::test_save_to_disk_2d[mpl-interactive-False-pdf] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in P...
============= 4 failed, 1045 passed, 8 skipped in 97.53s (0:01:37) =============</pre>

python313Packages.qcodes
<pre>5.83s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-True-True]
5.79s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-False]
5.35s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-True]
5.29s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-True-False]
5.26s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-False]
5.25s call     tests/dataset/dond/test_doNd.py::test_dond_2d_verify_shape[Multi2DSetPointParam]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2491 passed, 270 skipped, 6 xfailed in 292.95s (0:04:52) ======</pre>

python313Packages.skops
<pre>
skops/io/tests/test_persist.py::test_can_persist_fitted[ExtraTreesClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[ExtraTreesClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[RandomForestClassifier(n_estimators=5)]
skops/io/tests/test_persist.py::test_can_persist_fitted[RandomForestClassifier(n_estimators=5)]
  /nix/store/hxq5zpgzx4rh1lky2v3sndvv02x5y1li-python3.13-scikit-learn-1.6.1/lib/python3.13/site-packages/sklearn/ensemble/_forest.py:994: RuntimeWarning: divide by zero encountered in log
    return np.log(proba)

skops/io/tests/test_persist.py::test_can_persist_fitted[GraphicalLassoCV(alphas=[1,2],cv=3,max_iter=5)]
  /nix/store/bw7w2i91zwr0k0pxgjwdmqlinb0g8mg5-python3.13-numpy-2.3.1/lib/python3.13/site-packages/numpy/_core/_methods.py:190: RuntimeWarning: invalid value encountered in subtract
    x = asanyarray(arr - arrmean)

skops/io/tests/test_persist.py::test_can_persist_fitted[FunctionTransformer(func=<ufunc'sqrt'>,inverse_func=<ufunc'square'>)]
  /nix/store/hxq5zpgzx4rh1lky2v3sndvv02x5y1li-python3.13-scikit-learn-1.6.1/lib/python3.13/site-packages/sklearn/preprocessing/_function_transformer.py:387: RuntimeWarning: invalid value encountered in sqrt
    return func(X, **(kw_args if kw_args else {}))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/io/tests/test_persist.py::test_dump_and_load_with_file_wrapper - DeprecationWarning: scipy.optimize: The `disp` and `iprint` options of the ...
= 1 failed, 982 passed, 65 skipped, 3 deselected, 2 xfailed, 22 warnings in 63.57s (0:01:03) =</pre>
