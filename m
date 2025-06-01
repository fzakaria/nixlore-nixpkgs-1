From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spsdk-mcu-link: 0.6.0 -> 0.6.4
Date: Sun, 01 Jun 2025 08:45:54 +0000
Message-ID: <412821.c2926833939@nixpkgs.nixlore.dev>
In-Reply-To: <412821@nixpkgs.nixlore.dev>
References: <412821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412821#issuecomment-2926833939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412821 --package python3Packages.spsdk-mcu-link.tests`
Commit: `bec98930c2482a47df52f9e190a8159aa9fb65c6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python3Packages.spsdk-mcu-link.tests.pytest
- python3Packages.spsdk-mcu-link.tests.pytest.dist (python3Packages.spsdk-mcu-link.tests.pytest.dist.dist)

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python3Packages.spsdk-mcu-link.tests.pytest
- python3Packages.spsdk-mcu-link.tests.pytest.dist

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python3Packages.spsdk-mcu-link.tests.pytest
- python3Packages.spsdk-mcu-link.tests.pytest.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python3Packages.spsdk-mcu-link.tests.pytest
- python3Packages.spsdk-mcu-link.tests.pytest.dist (python3Packages.spsdk-mcu-link.tests.pytest.dist.dist)

---

Error logs: `x86_64-linux`

python3Packages.spsdk-mcu-link.tests.pytest
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/r2a98prxsjfpp44q04jxny2v1hafmmy4-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/__init__.py", line 29, in <module>
    from .probe import DebugProbeMCULink  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r2a98prxsjfpp44q04jxny2v1hafmmy4-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/probe.py", line 22, in <module>
    from .dapper import DapperFactory, Interface, WebixDapper
  File "/nix/store/r2a98prxsjfpp44q04jxny2v1hafmmy4-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/__init__.py", line 23, in <module>
    from .webix_dapper import DapperFactory, DapperProbeInfo, WebixDapper
  File "/nix/store/r2a98prxsjfpp44q04jxny2v1hafmmy4-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/webix_dapper.py", line 23, in <module>
    from .webix_dapper_wasm import WebixDapperWasm
  File "/nix/store/r2a98prxsjfpp44q04jxny2v1hafmmy4-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/webix_dapper_wasm.py", line 17, in <module>
    import wasmtime
ModuleNotFoundError: No module named 'wasmtime'</pre>

---

Error logs: `aarch64-darwin`

python3Packages.spsdk-mcu-link.tests.pytest
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/00ij6sakkp17ja5dks5vhsv547fld5fd-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/__init__.py", line 29, in <module>
    from .probe import DebugProbeMCULink  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/00ij6sakkp17ja5dks5vhsv547fld5fd-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/probe.py", line 22, in <module>
    from .dapper import DapperFactory, Interface, WebixDapper
  File "/nix/store/00ij6sakkp17ja5dks5vhsv547fld5fd-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/__init__.py", line 23, in <module>
    from .webix_dapper import DapperFactory, DapperProbeInfo, WebixDapper
  File "/nix/store/00ij6sakkp17ja5dks5vhsv547fld5fd-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/webix_dapper.py", line 23, in <module>
    from .webix_dapper_wasm import WebixDapperWasm
  File "/nix/store/00ij6sakkp17ja5dks5vhsv547fld5fd-python3.12-spsdk-mcu-link-0.6.4/lib/python3.12/site-packages/spsdk_mcu_link/dapper/webix_dapper_wasm.py", line 17, in <module>
    import wasmtime
ModuleNotFoundError: No module named 'wasmtime'</pre>
