From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gopls: 0.18.1 -> 0.19.1
Date: Sat, 21 Jun 2025 15:57:16 +0000
Message-ID: <418541.c2993648172@nixpkgs.nixlore.dev>
In-Reply-To: <418541@nixpkgs.nixlore.dev>
References: <418541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418541#issuecomment-2993648172
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to build on any platform.

## `nixpkgs-review` result for [#418541](https://github.com/NixOS/nixpkgs/pull/418541)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418541 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15797265552

---
### `x86_64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- gopls
- vimPlugins.YouCompleteMe
- ycmd

---

Error logs: `x86_64-linux`

gopls
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdpazg8pc6sb2wj6b1rxn02m8hf7ckdf-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
Building subPackage ./internal/analysis/gofix/cmd/gofix
stat /build/source/gopls/internal/analysis/gofix/cmd/gofix: directory not found</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- gopls
- vimPlugins.YouCompleteMe
- ycmd

---

Error logs: `aarch64-linux`

gopls
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdpazg8pc6sb2wj6b1rxn02m8hf7ckdf-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
Building subPackage ./internal/analysis/gofix/cmd/gofix
stat /build/source/gopls/internal/analysis/gofix/cmd/gofix: directory not found</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gopls
- vimPlugins.YouCompleteMe
- ycmd

---

Error logs: `x86_64-darwin`

gopls
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdpazg8pc6sb2wj6b1rxn02m8hf7ckdf-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
Building subPackage ./internal/analysis/gofix/cmd/gofix
stat /private/tmp/nix-build-gopls-0.19.1.drv-0/source/gopls/internal/analysis/gofix/cmd/gofix: directory not found</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gopls
- vimPlugins.YouCompleteMe
- ycmd

---

Error logs: `aarch64-darwin`

gopls
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdpazg8pc6sb2wj6b1rxn02m8hf7ckdf-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
Building subPackage ./internal/analysis/gofix/cmd/gofix
stat /private/tmp/nix-build-gopls-0.19.1.drv-0/source/gopls/internal/analysis/gofix/cmd/gofix: directory not found</pre>
