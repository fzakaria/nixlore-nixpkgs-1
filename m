From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Tue, 15 Jul 2025 08:13:20 +0000
Message-ID: <415996.c3072601855@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3072601855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415996`
Commit: `129a9235ee69d22c452610b2d803991150e1d2c9`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- blender

---

Error logs: `x86_64-darwin`

blender
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p92nzbhynsnrniqg6y3vp3szbdmgzhyd-blender-98a949f
source root is blender-98a949f
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/vf3k5srr6xy7am4awrb9nh1v9b303jv9-darwin.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 2601 (offset 34 lines).
patching file build_files/cmake/platform/platform_apple.cmake
Hunk #5 FAILED at 353.
Hunk #6 FAILED at 438.
2 out of 6 hunks FAILED -- saving rejects to file build_files/cmake/platform/platform_apple.cmake.rej
patching file source/blender/blendthumb/CMakeLists.txt
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file source/blender/blendthumb/CMakeLists.txt.rej</pre>
