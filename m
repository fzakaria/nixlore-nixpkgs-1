From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadps4 `Cannot mix incompatible Qt library (6.7.2) with this library (6.8.0)`
Date: Fri, 18 Oct 2024 19:41:57 +0000
Message-ID: <349618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349618
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to run shadps4 from nix run/shell since it's not yet on unstable

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run 'github:nixos/nixpkgs?ref=nixos-unstable#shadps4`
```
nix run 'github:nixos/nixpkgs?ref=nixos-unstable#shadps4'
Cannot mix incompatible Qt library (6.7.2) with this library (6.8.0)
fish: Job 1, 'nix run 'github:nixos/nixpkgs?r…' terminated by signal SIGABRT (Abort)
```
### Expected behavior
Programs starts

### Notify maintainers

@ryand56

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349618
