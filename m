From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.app-model: 0.3.1 -> 0.4.0
Date: Thu, 26 Jun 2025 08:21:57 +0000
Message-ID: <420155.c3007626192@nixpkgs.nixlore.dev>
In-Reply-To: <420155@nixpkgs.nixlore.dev>
References: <420155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420155#issuecomment-3007626192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420155`
Commit: `466b1bb652d06be3aff1f5f3c378983ada77297e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)

  :white_check_mark: 2 packages built:

- python312Packages.app-model
- python312Packages.app-model.dist

---

Error logs: `x86_64-linux`

napari
<pre>adding 'napari_builtins/_tests/test_ndims_balls.py'
adding 'napari_builtins/_tests/test_reader.py'
adding 'napari_builtins/_tests/test_writer.py'
adding 'napari_builtins/io/__init__.py'
adding 'napari_builtins/io/_read.py'
adding 'napari_builtins/io/_write.py'
adding 'napari-0.6.1.dist-info/METADATA'
adding 'napari-0.6.1.dist-info/WHEEL'
adding 'napari-0.6.1.dist-info/entry_points.txt'
adding 'napari-0.6.1.dist-info/top_level.txt'
adding 'napari-0.6.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built napari-0.6.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for napari-0.6.1-py3-none-any.whl
  - app-model<0.4.0,>=0.3.0 not satisfied by version 0.4.0</pre>
