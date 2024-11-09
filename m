From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.polars: 1.7.1 -> 1.12.0
Date: Sat, 09 Nov 2024 20:10:33 +0000
Message-ID: <354656.c2466440825@nixpkgs.nixlore.dev>
In-Reply-To: <354656@nixpkgs.nixlore.dev>
References: <354656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354656#issuecomment-2466440825
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354656`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 195 packages built:

- ansible (python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python312Packages.ansible-core.dist)
- ansible_2_15
- ansible_2_15.dist
- ansible_2_16
- ansible_2_16.dist
- appdaemon
- appdaemon.dist
- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- deepdiff (python312Packages.deepdiff)
- deepdiff.dist (python312Packages.deepdiff.dist)
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- immich-machine-learning
- immich-machine-learning.dist
- marimo (python312Packages.marimo)
- marimo.dist (python312Packages.marimo.dist)
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.altair
- python311Packages.altair.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.ansible.dist
- python311Packages.atsim-potentials
- python311Packages.atsim-potentials.dist
- python311Packages.dbt-adapters
- python311Packages.dbt-adapters.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-common
- python311Packages.dbt-common.dist
- python311Packages.dbt-core
- python311Packages.dbt-core.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist
- python311Packages.deepdiff
- python311Packages.deepdiff.dist
- python311Packages.dipy
- python311Packages.dipy.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.graphrag
- python311Packages.graphrag.dist
- python311Packages.great-tables
- python311Packages.great-tables.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.jupysql
- python311Packages.jupysql.dist
- python311Packages.lancedb
- python311Packages.lancedb.dist
- python311Packages.marimo
- python311Packages.marimo.dist
- python311Packages.molecule
- python311Packages.molecule.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.narwhals
- python311Packages.narwhals.dist
- python311Packages.polars
- python311Packages.polars.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
- python311Packages.pylance
- python311Packages.pylance.dist
- python311Packages.pylitterbot
- python311Packages.pylitterbot.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.qcodes
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.qcodes.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.trx-python
- python311Packages.trx-python.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- python311Packages.vega
- python311Packages.vega.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.atsim-potentials
- python312Packages.atsim-potentials.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.polars
- python312Packages.polars.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pylitterbot
- python312Packages.pylitterbot.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.trx-python
- python312Packages.trx-python.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python312Packages.vega
- python312Packages.vega.dist
- sherlock
- sherlock.dist
- sublime-music
- sublime-music.dist
