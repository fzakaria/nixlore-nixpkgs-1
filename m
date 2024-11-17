From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opentelemetry-collector-contrib
Date: Sun, 17 Nov 2024 13:28:02 +0000
Message-ID: <356708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356708
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `opentelemetry-collector-contrib`
2. view contents of result

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/g3kmgm4z39khdfm18lr924xbkpgsh1g4-source
source root is source/cmd/otelcontribcol
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/vlqk2b12bak2ajjkc4kmamdqpqr8wil9-opentelemetry-collector-contrib-0.112.0
checking for references to /build/ in /nix/store/vlqk2b12bak2ajjkc4kmamdqpqr8wil9-opentelemetry-collector-contrib-0.112.0...
patching script interpreter paths in /nix/store/vlqk2b12bak2ajjkc4kmamdqpqr8wil9-opentelemetry-collector-contrib-0.112.0
```
## Additional context

While the package "builds", it produces no output. I bisected this and its last package bump caused this: c65eb72d9587a416ac083d76f1d862217cb912f2

## Metadata

## Notify maintainers

@06kellyjac @uri-canva

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356708
