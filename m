From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.albucore: 0.0.24 -> 0.0.33
Date: Wed, 11 Jun 2025 07:35:14 +0000
Message-ID: <415449.c2961564972@nixpkgs.nixlore.dev>
In-Reply-To: <415449@nixpkgs.nixlore.dev>
References: <415449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415449#issuecomment-2961564972
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415449`
Commit: `8929f3d45a6bacc5b89131220fffb33f6385d208`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- immich-machine-learning
- immich-machine-learning.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.insightface
- python313Packages.insightface.dist

  :white_check_mark: 4 packages built:

- python312Packages.albucore
- python312Packages.albucore.dist
- python313Packages.albucore
- python313Packages.albucore.dist

---

Error logs: `x86_64-linux`

python312Packages.albumentations
<pre>adding 'albumentations/pytorch/__init__.py'
adding 'albumentations/pytorch/transforms.py'
adding 'albumentations-2.0.8.dist-info/licenses/LICENSE'
adding 'albumentations-2.0.8.dist-info/METADATA'
adding 'albumentations-2.0.8.dist-info/WHEEL'
adding 'albumentations-2.0.8.dist-info/top_level.txt'
adding 'albumentations-2.0.8.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built albumentations-2.0.8-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/albumentations-2.0.8...OK
Repacking wheel as ./albumentations-2.0.8-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for albumentations-2.0.8-py3-none-any.whl
  - albucore==0.0.24 not satisfied by version 0.0.25</pre>
