From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.fairseq
Date: Wed, 20 Nov 2024 08:05:42 +0000
Message-ID: <357497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357497
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build `python3Packages.fairseq` **on master**
2. See error involving torchaudio dependency constraint

## Build log

Partial build log
Full log was too big for GitHub Issues.
```
......
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 19 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fairseq-0.12.3-cp312-cp312-linux_aarch64.whl
  - torchaudio>=0.8.0 not satisfied by version 2.5.1a0
```
## Additional context

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.163, NixOS, 24.11 (Vicuna), 24.11.20240723.2874fc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/home/tomodachi94/nixpkgs`

## Notify maintainers

@happysalada

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357497
