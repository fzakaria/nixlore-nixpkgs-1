From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepdiff: disable test on darwin that times out in Hydra
Date: Sun, 04 May 2025 04:01:03 +0000
Message-ID: <404021.c2848989599@nixpkgs.nixlore.dev>
In-Reply-To: <404021@nixpkgs.nixlore.dev>
References: <404021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404021#issuecomment-2848989599
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404021`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli-extensions.confcom
- azure-cli-extensions.confcom.dist
- open-webui
- open-webui.dist

  :x: 54 packages failed to build:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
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
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist
- python313Packages.pylitterbot
- python313Packages.pylitterbot.dist
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist

  :white_check_mark: 49 packages built:

- appdaemon
- appdaemon.dist
- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- deepdiff (python312Packages.deepdiff)
- deepdiff.dist (python312Packages.deepdiff.dist)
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
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.atopile
- python312Packages.atopile.dist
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
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python312Packages.pylitterbot
- python312Packages.pylitterbot.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python313Packages.deepdiff
- python313Packages.deepdiff.dist
- python313Packages.qcodes
- python313Packages.qcodes.dist
- unstructured-api

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli-extensions.confcom
- azure-cli-extensions.confcom.dist
- open-webui
- open-webui.dist

  :x: 57 packages failed to build:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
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
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.pylitterbot
- python313Packages.pylitterbot.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- unstructured-api

  :white_check_mark: 46 packages built:

- appdaemon
- appdaemon.dist
- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- deepdiff (python312Packages.deepdiff)
- deepdiff.dist (python312Packages.deepdiff.dist)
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
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.atopile
- python312Packages.atopile.dist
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
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python312Packages.pylitterbot
- python312Packages.pylitterbot.dist
- python312Packages.qcodes
- python312Packages.qcodes.dist
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python313Packages.deepdiff
- python313Packages.deepdiff.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist
