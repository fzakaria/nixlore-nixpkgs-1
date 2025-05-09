From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mocket: fix __darwinAllowLocalNetworking attr name
Date: Fri, 09 May 2025 01:35:20 +0000
Message-ID: <402825.c2864848749@nixpkgs.nixlore.dev>
In-Reply-To: <402825@nixpkgs.nixlore.dev>
References: <402825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402825#issuecomment-2864848749
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402825`

---
### `aarch64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.parsedmarc
- python312Packages.parsedmarc.dist
- python313Packages.parsedmarc
- python313Packages.parsedmarc.dist

  :x: 52 packages failed to build:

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
- parsedmarc
- parsedmarc.dist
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
- python312Packages.geoip2
- python312Packages.geoip2.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.sopel
- python312Packages.sopel.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python313Packages.geoip2
- python313Packages.geoip2.dist
- python313Packages.mocket
- python313Packages.mocket.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.sopel
- python313Packages.sopel.dist

  :white_check_mark: 2 packages built:

- python312Packages.mocket
- python312Packages.mocket.dist
