From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 1.2.0 -> 1.2.1
Date: Mon, 10 Mar 2025 20:22:48 +0000
Message-ID: <387617.c2711736170@nixpkgs.nixlore.dev>
In-Reply-To: <387617@nixpkgs.nixlore.dev>
References: <387617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387617#issuecomment-2711736170
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 387617`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist

  :x: 10 packages failed to build:

- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist

  :white_check_mark: 92 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mycli
- mycli.dist
- private-gpt
- private-gpt.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.langgraph.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vega
- python312Packages.vega.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.altair
- python313Packages.altair.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- vimPlugins.nvim-dbee

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist

  :x: 10 packages failed to build:

- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist

  :white_check_mark: 88 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mycli
- mycli.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.langgraph.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vega
- python312Packages.vega.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.altair
- python313Packages.altair.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- vimPlugins.nvim-dbee

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist

  :x: 10 packages failed to build:

- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist

  :white_check_mark: 86 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mycli
- mycli.dist
- private-gpt
- private-gpt.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.altair
- python313Packages.altair.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.vega
- python313Packages.vega.dist
- vimPlugins.nvim-dbee

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python313Packages.great-expectations
- python313Packages.great-expectations.dist

  :x: 10 packages failed to build:

- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist

  :white_check_mark: 86 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- duckdb
- duckdb.dev
- duckdb.lib
- harlequin
- harlequin.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- mycli
- mycli.dist
- private-gpt
- private-gpt.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langgraph-checkpoint-duckdb
- python312Packages.langgraph-checkpoint-duckdb.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python313Packages.acquire
- python313Packages.acquire.dist
- python313Packages.altair
- python313Packages.altair.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langgraph-checkpoint-duckdb
- python313Packages.langgraph-checkpoint-duckdb.dist
- python313Packages.marimo
- python313Packages.marimo.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.streamlit
- python313Packages.streamlit.dist
- python313Packages.vega
- python313Packages.vega.dist
- vimPlugins.nvim-dbee
