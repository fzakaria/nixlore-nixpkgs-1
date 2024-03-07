From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jasper 4.2.1 (unstable)
Date: Thu, 07 Mar 2024 15:17:05 +0000
Message-ID: <294067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294067
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix flake update
2. home-manager --flake <myFlake> switch

### Build log
```
building '/nix/store/xxqxfjrskz4zqlngql8hf8ffldga6mbs-jasper-4.2.1.drv'...                                                 │
error: cycle detected in build of '/nix/store/xxqxfjrskz4zqlngql8hf8ffldga6mbs-jasper-4.2.1.drv' in the references of outpu│
t 'lib' from output 'out'  
```
### Additional context

Platform: aarch64-darwin
Nix: Unstable
Japser version: 4.2.1

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"                                                                                │
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):                                                      │
  /nix/store/xkkpiw8wj0cglvkzpp8gd2h5mgsq1kik-DarwinTools-1                                                                │
  /nix/store/highid3c54gk59sxhibjhkyq2s2yvrch-nix-info                                                                     │
copying path '/nix/store/xkkpiw8wj0cglvkzpp8gd2h5mgsq1kik-DarwinTools-1' from 'https://cache.nixos.org'...                 │
copying path '/nix/store/highid3c54gk59sxhibjhkyq2s2yvrch-nix-info' from 'https://cache.nixos.org'...                      │
 - system: `"aarch64-darwin"`                                                                                              │
 - host os: `Darwin 23.3.0, macOS 14.3.1`                                                                                  │
 - multi-user?: `yes`                                                                                                      │
 - sandbox: `no`                                                                                                           │
 - version: `nix-env (Nix) 2.20.3`                                                                                         │
 - channels(root): `""`                                                                                                    │
 - nixpkgs: `/nix/store/8ny3r3jvj17ljzc89h9rpfr56a7nyn8c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294067
