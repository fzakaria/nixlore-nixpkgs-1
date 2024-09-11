From: "TheSaintDiratof" <TheSaintDiratof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: expand-response-params
Date: Wed, 11 Sep 2024 02:30:44 +0000
Message-ID: <341134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341134
X-GitHub-Login: TheSaintDiratof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install fresh FreeBSD 14.1-RELEASE
2. build expand-response-params

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/nnrdjb3bfq1gl9hqzmy0ia1vq0vpl9zw-binutils/bin/ld: cannot find -lgcc: No such file or directory
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

I cannot run nix-shell -p nix-info --run "nix-info-m"
I have tried installing nix from binary repos and ports
```console
[user@system:~]$ uname -a
FreeBSD MbIcJIuTeJIb 14.1-RELEASE FreeBSD 14.1-RELEASE releng/14.1-n267679-10e31f0946d8 GENERIC amd64
[user@system:~]$ nix --version
nix (Nix) 2.20.2
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341134
