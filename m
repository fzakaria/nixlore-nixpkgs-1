From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.25.5 -> 2.25.9
Date: Sat, 14 Jun 2025 04:29:35 +0000
Message-ID: <416496.c2972246984@nixpkgs.nixlore.dev>
In-Reply-To: <416496@nixpkgs.nixlore.dev>
References: <416496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416496#issuecomment-2972246984
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416496`
Commit: `4cf4701afda2f345bb9ce3117b59123f1bed463b`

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
 - Adding pdm-2.25.0.dist-info/RECORD -> pdm-2.25.0.dist-info/RECORD
Successfully built pdm-2.25.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdm-2.25.0...OK
Repacking wheel as ./pdm-2.25.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.25.0-py3-none-any.whl
  - pbs-installer>=2025.6.6 not satisfied by version 2025.3.17</pre>
