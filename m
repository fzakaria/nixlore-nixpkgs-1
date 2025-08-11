From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Mon, 11 Aug 2025 08:25:41 +0000
Message-ID: <393261.c3173736019@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#issuecomment-3173736019
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 393261`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16874650883

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.kicad-python
- python312Packages.kicad-python.dist
- python313Packages.atopile
- python313Packages.atopile.dist

  :white_check_mark: 18 packages built:

- python312Packages.atopile-easyeda2kicad
- python312Packages.atopile-easyeda2kicad.dist
- python312Packages.fastapi-github-oidc
- python312Packages.fastapi-github-oidc.dist
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.protoletariat
- python312Packages.protoletariat.dist
- python313Packages.atopile-easyeda2kicad
- python313Packages.atopile-easyeda2kicad.dist
- python313Packages.fastapi-github-oidc
- python313Packages.fastapi-github-oidc.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist

---

Error logs: `x86_64-linux`

python312Packages.kicad-python
<pre>Writing mypy to schematic/schematic_commands_pb2.pyi
Writing mypy to schematic/schematic_types_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any of the parent directories): .git
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built kicad_python-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kicad_python-0.4.0...OK
Repacking wheel as ./kicad_python-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kicad_python-0.4.0-py3-none-any.whl
  - typing-extensions not installed</pre>

python313Packages.atopile
<pre>........................................................................ [ 42%]
...........................................s....s.....s......ssss.s..... [ 47%]
................s.s...s..s.s.................s.ss....................... [ 53%]
........................................................................ [ 58%]
........................................................................ [ 63%]
........................................................................ [ 69%]
........................................................................ [ 74%]
...........................................ss........................... [ 79%]
...................................s.................................... [ 85%]
............................................x.s......................... [ 90%]
...........................................................F.error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fffc025de50>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
.error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fffc025fc50>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
...error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7ffff441afd0>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
....... [ 95%]
........................................................                 [100%]
=================================== FAILURES ===================================
/nix/store/clsk17qm3lnn1z43a40qci97pxgpm4zq-python3.13-atopile-0.11.2/lib/python3.13/site-packages/faebryk/core/pathfinder.py:41: Failed: Timeout (>10.0s) from pytest-timeout.
=========================== short test summary info ============================
FAILED test/core/performance/test_performance_mifs.py::test_performance_mifs_bus_params[RP2040] - Failed: Timeout (>10.0s) from pytest-timeout.
=========== 1 failed, 1303 passed, 27 skipped, 21 xfailed in 50.99s ============</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.kicad-python
- python312Packages.kicad-python.dist

  :white_check_mark: 20 packages built:

- python312Packages.atopile-easyeda2kicad
- python312Packages.atopile-easyeda2kicad.dist
- python312Packages.fastapi-github-oidc
- python312Packages.fastapi-github-oidc.dist
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.protoletariat
- python312Packages.protoletariat.dist
- python313Packages.atopile
- python313Packages.atopile-easyeda2kicad
- python313Packages.atopile-easyeda2kicad.dist
- python313Packages.atopile.dist
- python313Packages.fastapi-github-oidc
- python313Packages.fastapi-github-oidc.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist

---

Error logs: `aarch64-linux`

python312Packages.kicad-python
<pre>Writing mypy to schematic/schematic_commands_pb2.pyi
Writing mypy to schematic/schematic_types_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any of the parent directories): .git
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built kicad_python-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kicad_python-0.4.0...OK
Repacking wheel as ./kicad_python-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kicad_python-0.4.0-py3-none-any.whl
  - typing-extensions not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.kicad-python
- python312Packages.kicad-python.dist

  :white_check_mark: 14 packages built:

- python312Packages.atopile-easyeda2kicad
- python312Packages.atopile-easyeda2kicad.dist
- python312Packages.fastapi-github-oidc
- python312Packages.fastapi-github-oidc.dist
- python312Packages.protoletariat
- python312Packages.protoletariat.dist
- python313Packages.atopile-easyeda2kicad
- python313Packages.atopile-easyeda2kicad.dist
- python313Packages.fastapi-github-oidc
- python313Packages.fastapi-github-oidc.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist

---

Error logs: `x86_64-darwin`

python312Packages.kicad-python
<pre>Writing mypy to common/commands/project_commands_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built kicad_python-0.4.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-7282-1254798585/source/dist /nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-7282-1254798585/source
Unpacking to: unpacked/kicad_python-0.4.0...OK
Repacking wheel as ./kicad_python-0.4.0-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-7282-1254798585/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kicad_python-0.4.0-py3-none-any.whl
  - typing-extensions not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.kicad-python
- python312Packages.kicad-python.dist

  :white_check_mark: 14 packages built:

- python312Packages.atopile-easyeda2kicad
- python312Packages.atopile-easyeda2kicad.dist
- python312Packages.fastapi-github-oidc
- python312Packages.fastapi-github-oidc.dist
- python312Packages.protoletariat
- python312Packages.protoletariat.dist
- python313Packages.atopile-easyeda2kicad
- python313Packages.atopile-easyeda2kicad.dist
- python313Packages.fastapi-github-oidc
- python313Packages.fastapi-github-oidc.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist

---

Error logs: `aarch64-darwin`

python312Packages.kicad-python
<pre>Writing mypy to common/commands/project_commands_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built kicad_python-0.4.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-3000-2219280320/source/dist /nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-3000-2219280320/source
Unpacking to: unpacked/kicad_python-0.4.0...OK
Repacking wheel as ./kicad_python-0.4.0-py3-none-any.whl...OK
/nix/build/nix-build-python3.12-kicad-python-0.4.0.drv-3000-2219280320/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kicad_python-0.4.0-py3-none-any.whl
  - typing-extensions not installed</pre>
