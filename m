From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nph
Date: Wed, 20 Nov 2024 23:09:16 +0000
Message-ID: <357702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357702
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *nph*

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qgjkh5vvrvr323nnrz91idm03424ipc8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
generating config.nims
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build job 0: nim compile  --parallelBuild:8 --outdir:/nix/store/fzm0bbsb2j64zlavb94hzsmzw17ww40a-nph-0.6.0/bin src/nph
[1m[0m[32mHint: [0mused config file '/nix/store/pb5f79rm3fqjw2ibvv1gs68mnwbj5kzy-x86_64-unknown-linux-gnu-nim-wrapper-2.2.0/etc/nim/nim.cfg'[36m [Conf][0m[0m
[1m[0m[32mHint: [0mused config file '/nix/store/pb5f79rm3fqjw2ibvv1gs68mnwbj5kzy-x86_64-unknown-linux-gnu-nim-wrapper-2.2.0/etc/nim/config.nims'[36m [Conf][0m[0m
[1m[0m[32mHint: [0mused config file '/build/source/config.nims'[36m [Conf][0m[0m
[1m[0m[32mHint: [0mused config file '/build/source/src/nim.cfg'[36m [Conf][0m[0m
........................................................................................................................................................
[1m/build/source/src/astyaml.nim(107, 39) [0m[31mError: [0mundeclared field: 'r' for type ast.TLoc [type declared in /nix/store/a2zn6l2v79wzvbnjkvrh7l2ccpj61bd9-nim-unwrapped-2.2.0/nim/compiler/ast.nim(650, 3)][36m[0m[0m
build phase failed

```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241118.5083ec8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20241119-b0d7a81
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/daylin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/daylin/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/daylin/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/daylin/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/a54db2zb3kbp0wanzsy70jnh8w4ghyzw-lix-2.92.0-dev-pre20241119-b0d7a81/share`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source`
```
## Notify maintainers

@sigmanificient

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357702
