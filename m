From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.25.5 -> 2.25.9
Date: Mon, 04 Aug 2025 06:23:08 +0000
Message-ID: <416496.c3149280565@nixpkgs.nixlore.dev>
In-Reply-To: <416496@nixpkgs.nixlore.dev>
References: <416496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416496#issuecomment-3149280565
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416496`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/16715538022

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `x86_64-linux`

pdm
<pre> - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -> pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -> pdm/resolver/uv.py
 - Adding src/pdm/signals.py -> pdm/signals.py
 - Adding src/pdm/termui.py -> pdm/termui.py
 - Adding src/pdm/utils.py -> pdm/utils.py
 - Adding pdm-2.25.5.dist-info/RECORD -> pdm-2.25.5.dist-info/RECORD
Successfully built pdm-2.25.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdm-2.25.5...OK
Repacking wheel as ./pdm-2.25.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.25.5-py3-none-any.whl
  - findpython<1.0.0a0,>=0.7.0 not satisfied by version 0.6.3</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `aarch64-linux`

pdm
<pre> - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -> pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -> pdm/resolver/uv.py
 - Adding src/pdm/signals.py -> pdm/signals.py
 - Adding src/pdm/termui.py -> pdm/termui.py
 - Adding src/pdm/utils.py -> pdm/utils.py
 - Adding pdm-2.25.5.dist-info/RECORD -> pdm-2.25.5.dist-info/RECORD
Successfully built pdm-2.25.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdm-2.25.5...OK
Repacking wheel as ./pdm-2.25.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.25.5-py3-none-any.whl
  - findpython<1.0.0a0,>=0.7.0 not satisfied by version 0.6.3</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `x86_64-darwin`

pdm
<pre> - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -> pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -> pdm/resolver/uv.py
 - Adding src/pdm/signals.py -> pdm/signals.py
 - Adding src/pdm/termui.py -> pdm/termui.py
 - Adding src/pdm/utils.py -> pdm/utils.py
 - Adding pdm-2.25.5.dist-info/RECORD -> pdm-2.25.5.dist-info/RECORD
Successfully built pdm-2.25.5-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-pdm-2.25.5.drv-8228-2211074391/source/dist /nix/build/nix-build-pdm-2.25.5.drv-8228-2211074391/source
Unpacking to: unpacked/pdm-2.25.5...OK
Repacking wheel as ./pdm-2.25.5-py3-none-any.whl...OK
/nix/build/nix-build-pdm-2.25.5.drv-8228-2211074391/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.25.5-py3-none-any.whl
  - findpython<1.0.0a0,>=0.7.0 not satisfied by version 0.6.3</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `aarch64-darwin`

pdm
<pre> - Adding src/pdm/resolver/python.py -> pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -> pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -> pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -> pdm/resolver/uv.py
 - Adding src/pdm/signals.py -> pdm/signals.py
 - Adding src/pdm/termui.py -> pdm/termui.py
 - Adding src/pdm/utils.py -> pdm/utils.py
 - Adding pdm-2.25.5.dist-info/RECORD -> pdm-2.25.5.dist-info/RECORD
Successfully built pdm-2.25.5-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-pdm-2.25.5.drv-4914-3216822564/source/dist /nix/build/nix-build-pdm-2.25.5.drv-4914-3216822564/source
Unpacking to: unpacked/pdm-2.25.5...OK
Repacking wheel as ./pdm-2.25.5-py3-none-any.whl...OK
/nix/build/nix-build-pdm-2.25.5.drv-4914-3216822564/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.25.5-py3-none-any.whl
  - findpython<1.0.0a0,>=0.7.0 not satisfied by version 0.6.3</pre>
