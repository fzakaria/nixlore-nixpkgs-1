From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] duckdb: 1.1.2 -> 1.1.3
Date: Sun, 24 Nov 2024 14:25:38 +0000
Message-ID: <358619.c2496032405@nixpkgs.nixlore.dev>
In-Reply-To: <358619@nixpkgs.nixlore.dev>
References: <358619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358619#issuecomment-2496032405
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358619`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- private-gpt
- private-gpt.dist
- python311Packages.skops
- python311Packages.skops.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 95 packages built:

- acquire (python312Packages.acquire)
- acquire.dist (python312Packages.acquire.dist)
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
- python311Packages.altair
- python311Packages.altair.dist
- python311Packages.dissect-cobaltstrike
- python311Packages.dissect-cobaltstrike.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.flow-record
- python311Packages.flow-record.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.great-expectations
- python311Packages.great-expectations.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.jupysql
- python311Packages.jupysql.dist
- python311Packages.lancedb
- python311Packages.lancedb.dist
- python311Packages.langgraph
- python311Packages.langgraph-checkpoint-duckdb
- python311Packages.langgraph-checkpoint-duckdb.dist
- python311Packages.langgraph.dist
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.narwhals
- python311Packages.narwhals.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pylance
- python311Packages.pylance.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.vega
- python311Packages.vega.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.dissect
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.dissect-target
- python312Packages.dissect-target.dist
- python312Packages.dissect.dist
- python312Packages.duckdb
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.duckdb.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-expectations
- python312Packages.great-expectations.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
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
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- sbclPackages.duckdb
- vimPlugins.nvim-dbee
