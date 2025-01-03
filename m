From: "gleachkr" <gleachkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ocaml-ng.ocamlPackages_5_0.merlin
Date: Fri, 03 Jan 2025 20:30:33 +0000
Message-ID: <370708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370708
X-GitHub-Login: gleachkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix build nixpkgs#ocaml-ng.ocamlPackages_5_0.merlin

## Build log

Build Log
```
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
substituteStream() in derivation fix-paths.patch: ERROR: pattern @dot-merlin-reader@ doesn't match anything in file '/nix/store/v6gm59592w46wy2wk29bf5fhcfwm33h6-fix-paths.patch'
```
## Additional context

Discovered by @gregsgit

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/home/graham/.nix-defexpr/channels/nixpkgs`
```
## Notify maintainers

@vbgl

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370708
