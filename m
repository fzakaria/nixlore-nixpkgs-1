From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coffea: 2025.3.0 -> 0.7.29
Date: Mon, 07 Jul 2025 16:37:33 +0000
Message-ID: <423243.c3045868291@nixpkgs.nixlore.dev>
In-Reply-To: <423243@nixpkgs.nixlore.dev>
References: <423243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423243#issuecomment-3045868291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423243`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16122124931

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

---

Error logs: `x86_64-linux`

python312Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

---

Error logs: `aarch64-linux`

python312Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

---

Error logs: `x86_64-darwin`

python312Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source/dist /nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>

python313Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source/dist /nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

---

Error logs: `aarch64-darwin`

python312Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source/dist /nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/nix/build/nix-build-python3.12-coffea-0.7.29.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>

python313Packages.coffea
<pre>pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built coffea-0.7.29-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source/dist /nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source
Unpacking to: unpacked/coffea-0.7.29...OK
Repacking wheel as ./coffea-0.7.29-py2.py3-none-any.whl...OK
/nix/build/nix-build-python3.13-coffea-0.7.29.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for coffea-0.7.29-py2.py3-none-any.whl
  - awkward<2,>=1.10.3 not satisfied by version 2.8.5
  - numpy<2,>=1.18.0 not satisfied by version 2.3.0
  - setuptools<71 not satisfied by version 80.7.1.post0
  - uproot!=4.2.4,!=4.3.0,!=4.3.1,==4.*,>=4.1.6 not satisfied by version 5.6.2
  - uproot3-methods not installed
  - uproot3 not installed</pre>
