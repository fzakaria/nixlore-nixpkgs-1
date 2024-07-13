From: "chitoroagad" <chitoroagad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocm-llvm-compiler-rt-6.0.2
Date: Sat, 13 Jul 2024 11:57:26 +0000
Message-ID: <326799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326799
X-GitHub-Login: chitoroagad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *rocm-llvm-compiler-rt-6.0.2*

### Build log

https://gist.github.com/DariusChit/295e5f383b266232aecaad0bf864e9d6

### Additional context

Build fails when building ollama and opengl libs on amd igpu and dgpu.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326799
