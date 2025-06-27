From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.type-infer: 0.0.21 -> 0.0.22
Date: Fri, 27 Jun 2025 20:57:50 +0000
Message-ID: <403948.c3014339807@nixpkgs.nixlore.dev>
In-Reply-To: <403948@nixpkgs.nixlore.dev>
References: <403948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403948#issuecomment-3014339807
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403948`
Commit: `f811640e2a33c61e384cc252434a6298bb28e1f7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.mindsdb-evaluator
- python312Packages.mindsdb-evaluator.dist

  :white_check_mark: 4 packages built:

- python312Packages.dataprep-ml
- python312Packages.dataprep-ml.dist
- python312Packages.type-infer
- python312Packages.type-infer.dist

---

Error logs: `x86_64-linux`

python312Packages.mindsdb-evaluator
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mindsdb_evaluator-0.0.16-py3-none-any.whl
Finished creating a wheel...
/build/mindsdb_evaluator-0.0.16/dist /build/mindsdb_evaluator-0.0.16
Unpacking to: unpacked/mindsdb_evaluator-0.0.16...OK
Repacking wheel as ./mindsdb_evaluator-0.0.16-py3-none-any.whl...OK
/build/mindsdb_evaluator-0.0.16
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mindsdb_evaluator-0.0.16-py3-none-any.whl
  - type-infer==0.0.21 not satisfied by version 0.0.22</pre>
