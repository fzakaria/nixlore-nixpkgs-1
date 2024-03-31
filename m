From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffutils-3.10-riscv64-linux on qemu
Date: Sun, 31 Mar 2024 20:57:57 +0000
Message-ID: <300550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300550
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build diffutils-3.10-riscv64-linux

### Build log

[diffutils-log.txt](https://github.com/NixOS/nixpkgs/files/14817596/diffutils-log.txt)

### Additional context

i had suspended the system halfway through the build, and suspected that might have caused an issue, so i ran the build again and got the same result

### Notify maintainers

@dasJ
@alyssais

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
hive@sol ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240226.13aff9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/nix/store/1gpgihsi21bni03hy6i5ccw9lfrhnbqi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300550
