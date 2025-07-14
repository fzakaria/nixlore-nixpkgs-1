From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 08:23:06 +0000
Message-ID: <424987.c3068361230@nixpkgs.nixlore.dev>
In-Reply-To: <424987@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#issuecomment-3068361230
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424987`
Commit: `be59b186e035b1674225350a4df44d93a1d57c10`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- opencode

---

Error logs: `aarch64-linux`

opencode
<pre>Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/xvcpg24ifma8azbajik8hcz2digbysng-fix-models-macro.patch
patching file packages/opencode/src/provider/models-macro.ts
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
  [37ms]  minify  -20.37 MB (estimate)
  [12ms]  bundle  646 modules
  [44ms] compile  opencode
24 |     "dist/extend.*",
         ^
warn: wildcard sideEffects are not supported yet, which means this package will be deoptimized
   at /build/source/node_modules/zod-openapi/package.json:24:5
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
/nix/store/vs65yhllclrwgplxyp212zki70ywmfgc-stdenv-linux/setup: line 1772: installShellCompletion: command not found</pre>

---

Error logs: `aarch64-darwin`

opencode
<pre>    code: "EPERM"

Bun v1.2.18 (macOS arm64)
EPERM: operation not permitted, mkdir '/homeless-shelter'
    path: "/homeless-shelter",
 syscall: "mkdir",
   errno: -1,
    code: "EPERM"

Bun v1.2.18 (macOS arm64)
EPERM: operation not permitted, mkdir '/homeless-shelter'
    path: "/homeless-shelter",
 syscall: "mkdir",
   errno: -1,
    code: "EPERM"

Bun v1.2.18 (macOS arm64)</pre>
