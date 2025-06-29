From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt-websocket: 0.15.5 -> 0.16.0
Date: Sun, 29 Jun 2025 11:39:07 +0000
Message-ID: <415782.c3016620066@nixpkgs.nixlore.dev>
In-Reply-To: <415782@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782#issuecomment-3016620066
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415782`
Commit: `f8752fa0e1e712d2a4b62e93441c024125b7f8e8`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist

  :white_check_mark: 8 packages built:

- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

---

Error logs: `x86_64-linux`

python312Packages.jupyter-server-ydoc
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jupyter_server_ydoc-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyter_server_ydoc-2.0.2-py3-none-any.whl
  - pycrdt-websocket<0.16.0,>=0.15.0 not satisfied by version 0.16.0</pre>
