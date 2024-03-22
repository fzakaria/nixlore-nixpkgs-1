From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: thefuck-3.32
Date: Fri, 22 Mar 2024 20:02:21 +0000
Message-ID: <298154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298154
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. performed a 'nix flake update' in my standalone ~/.config/home-manager directory
2. I'm tracking nixpkgs-unstable
3. Then did a 'home-manager flake .#smayer@heresy switch -v'
4. Build of 'thefuck' fails with four test failures as noted in the build log

Verified this on both aarch64-darwin and x86_64-linux systems. Same error

### Build log
```
https://gist.github.com/mayersj1/5a9d8c28f0bec5d45d754098c29144ec
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/n4adgfc87gr37lmisvlxi4d0sxlr6kg7-DarwinTools-1
  /nix/store/pahmj55ad28yv2mw82881hqi32zfhckr-nix-info
copying path '/nix/store/n4adgfc87gr37lmisvlxi4d0sxlr6kg7-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/pahmj55ad28yv2mw82881hqi32zfhckr-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bv68i4l7g6s5sixxm0c9lcjdxhlkg0n5-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298154
