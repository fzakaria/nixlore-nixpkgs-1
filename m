From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.xnatpy: 0.5.1 -> 0.7.2
Date: Sat, 12 Jul 2025 15:26:54 +0000
Message-ID: <364393.c3065674106@nixpkgs.nixlore.dev>
In-Reply-To: <364393@nixpkgs.nixlore.dev>
References: <364393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364393#issuecomment-3065674106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364393`
Commit: `107d812a96e81ea0516b595565493b6bd2062809`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist

---

Error logs: `x86_64-linux`

python312Packages.xnatpy
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built xnat-0.7.0-py2.py3-none-any.whl
Finished creating a wheel...
/build/xnat-0.7.0/dist /build/xnat-0.7.0
Unpacking to: unpacked/xnat-0.7.0...OK
Repacking wheel as ./xnat-0.7.0-py2.py3-none-any.whl...OK
/build/xnat-0.7.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xnat-0.7.0-py2.py3-none-any.whl
  - pydicom~=2.3 not satisfied by version 3.0.1</pre>

---

Error logs: `aarch64-linux`

python312Packages.xnatpy
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built xnat-0.7.0-py2.py3-none-any.whl
Finished creating a wheel...
/build/xnat-0.7.0/dist /build/xnat-0.7.0
Unpacking to: unpacked/xnat-0.7.0...OK
Repacking wheel as ./xnat-0.7.0-py2.py3-none-any.whl...OK
/build/xnat-0.7.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xnat-0.7.0-py2.py3-none-any.whl
  - pydicom~=2.3 not satisfied by version 3.0.1</pre>
