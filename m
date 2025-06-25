From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unsloth: 2025.5.9 -> 2025.6.5
Date: Wed, 25 Jun 2025 07:48:34 +0000
Message-ID: <419812.c3003738970@nixpkgs.nixlore.dev>
In-Reply-To: <419812@nixpkgs.nixlore.dev>
References: <419812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419812#issuecomment-3003738970
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419812`
Commit: `0c15623e2dca084fa1fed27cf1b556ab524e395d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist

---

Error logs: `x86_64-linux`

python312Packages.unsloth-zoo
<pre>adding 'unsloth_zoo/temporary_patches/gemma.py'
adding 'unsloth_zoo/temporary_patches/misc.py'
adding 'unsloth_zoo-2025.6.4.dist-info/licenses/LICENSE'
adding 'unsloth_zoo-2025.6.4.dist-info/METADATA'
adding 'unsloth_zoo-2025.6.4.dist-info/WHEEL'
adding 'unsloth_zoo-2025.6.4.dist-info/top_level.txt'
adding 'unsloth_zoo-2025.6.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built unsloth_zoo-2025.6.4-py3-none-any.whl
Finished creating a wheel...
/build/unsloth_zoo-2025.6.4/dist /build/unsloth_zoo-2025.6.4
Unpacking to: unpacked/unsloth_zoo-2025.6.4...OK
Repacking wheel as ./unsloth_zoo-2025.6.4-py3-none-any.whl...OK
/build/unsloth_zoo-2025.6.4
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unsloth_zoo-2025.6.4-py3-none-any.whl
  - torch<=2.7.0 not satisfied by version 2.7.1</pre>
