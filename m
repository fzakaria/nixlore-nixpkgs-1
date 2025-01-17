From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-topology-views: init at 4.1.0
Date: Fri, 17 Jan 2025 11:23:45 +0000
Message-ID: <374515.c2598146845@nixpkgs.nixlore.dev>
In-Reply-To: <374515@nixpkgs.nixlore.dev>
References: <374515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374515#issuecomment-2598146845
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist

  :white_check_mark: 2 packages built:

- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
```
error: builder for '/nix/store/ra4dcr4xh4gk30mhsa91y4ajqw7smhdi-python3.13-netbox-topology-views-4.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: netbox_topology_views
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<string>", line 1, in <lambda>
       >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
       >                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/acxvfb890g9jawlxsj7zs8marxxvzrrs-python3-3.13.1/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/riff192xqj2zw4s4gmakzg112hs6sih3-python3.13-netbox-topology-views-4.1.0/lib/python3.13/site-packages/netbox_topology_views/__init__.py", line 1, in <module>
       >     from netbox.plugins import PluginConfig
       >   File "/nix/store/ilnv7bqc4whj0smxl872w4wy3w8lzvrh-netbox-4.1.7/opt/netbox/netbox/netbox/plugins/__init__.py", line 4, in <module>
       >     from django.apps import AppConfig
       > ModuleNotFoundError: No module named 'django'
       For full logs, run 'nix log /nix/store/ra4dcr4xh4gk30mhsa91y4ajqw7smhdi-python3.13-netbox-topology-views-4.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/mn76v02x38a6h320g8fav7bvzhmn33zb-review-shell.drv' failed to build
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
python313Packages.netbox-topology-views python313Packages.netbox-topology-views.dist
```
Due to the fact that the latest supported python version for netbox is currently 3.12 (https://netboxlabs.com/docs/netbox/en/stable/installation/3-netbox/), I disabled the plugin for future versions for now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
