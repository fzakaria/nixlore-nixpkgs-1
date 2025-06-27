From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aws-lambda-builders: 1.53.0 -> 1.56.0
Date: Fri, 27 Jun 2025 20:59:19 +0000
Message-ID: <403950.c3014342226@nixpkgs.nixlore.dev>
In-Reply-To: <403950@nixpkgs.nixlore.dev>
References: <403950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403950#issuecomment-3014342226
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403950`
Commit: `5223488b8f71de8783ea59e6481521cf188205cb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 4 packages built:

- python312Packages.aws-lambda-builders
- python312Packages.aws-lambda-builders.dist
- python313Packages.aws-lambda-builders
- python313Packages.aws-lambda-builders.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>adding 'samcli/vendor/serverlessrepo/parser.py'
adding 'samcli/vendor/serverlessrepo/publish.py'
adding 'aws_sam_cli-1.135.0.dist-info/METADATA'
adding 'aws_sam_cli-1.135.0.dist-info/WHEEL'
adding 'aws_sam_cli-1.135.0.dist-info/entry_points.txt'
adding 'aws_sam_cli-1.135.0.dist-info/top_level.txt'
adding 'aws_sam_cli-1.135.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built aws_sam_cli-1.135.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aws_sam_cli-1.135.0...OK
Repacking wheel as ./aws_sam_cli-1.135.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.135.0-py3-none-any.whl
  - aws-lambda-builders==1.53.0 not satisfied by version 1.54.0</pre>
