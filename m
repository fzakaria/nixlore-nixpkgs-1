From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Sun, 20 Oct 2024 12:37:32 +0000
Message-ID: <348567.c2424907057@nixpkgs.nixlore.dev>
In-Reply-To: <348567@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#issuecomment-2424907057
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348567`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- azure-cli-extensions.confcom
- azure-cli-extensions.confcom.dist

  :x: 24 packages failed to build:

- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- python311Packages.dbt-adapters
- python311Packages.dbt-adapters.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-core
- python311Packages.dbt-core.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist

  :white_check_mark: 117 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_17.dist ,python312Packages.ansible-core.dist)
- ansible_2_15
- ansible_2_15.dist
- ansible_2_16
- ansible_2_16.dist
- appdaemon
- appdaemon.dist
- deepdiff (python312Packages.deepdiff)
- deepdiff.dist (python312Packages.deepdiff.dist)
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- immich-machine-learning
- immich-machine-learning.dist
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
- python311Packages.dbt-common
- python311Packages.dbt-common.dist
- python311Packages.deepdiff
- python311Packages.deepdiff.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.molecule
- python311Packages.molecule.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.orderly-set
- python311Packages.orderly-set.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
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
- python311Packages.ttp
- python311Packages.ttp.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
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
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.orderly-set
- python312Packages.orderly-set.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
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
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- sherlock
- sherlock.dist
- sublime-music
- sublime-music.dist
