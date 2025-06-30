From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yangson: 1.6.2 -> 1.6.3
Date: Mon, 30 Jun 2025 08:15:24 +0000
Message-ID: <419112.c3018221124@nixpkgs.nixlore.dev>
In-Reply-To: <419112@nixpkgs.nixlore.dev>
References: <419112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419112#issuecomment-3018221124
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419112`
Commit: `dd4436e899237299f92b8861ad6d9d416dc39ee4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- scap-security-guide

  :x: 4 packages failed to build:

- napalm
- napalm.dist
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist

  :white_check_mark: 65 packages built:

- ansible (python313Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- peering-manager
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
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.ttp
- python312Packages.ttp.dist
- python312Packages.yangson
- python312Packages.yangson.dist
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
- python313Packages.napalm
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.yangson
- python313Packages.yangson.dist

---

Error logs: `x86_64-linux`

python313Packages.napalm-hp-procurve
<pre>  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/z2ilbw2q2dp57n0fngbkdyk8lyrl7n0i-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/__init__.py", line 16, in <module>
    from napalm_procurve.procurve import ProcurveDriver
  File "/nix/store/z2ilbw2q2dp57n0fngbkdyk8lyrl7n0i-python3.13-napalm-hp-procurve-0.7.0/lib/python3.13/site-packages/napalm_procurve/procurve.py", line 26, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'</pre>
