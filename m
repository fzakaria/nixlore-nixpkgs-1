From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fakeroot (on darwin)
Date: Wed, 21 Aug 2024 15:44:36 +0000
Message-ID: <336344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336344
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fakeroot on a x86_64-darwin or aarch64-darwin system

### Build log

https://hydra.nixos.org/build/269425908/nixlog/1

https://hydra.nixos.org/build/269425908

### Additional context

Fails for me locally, and appears to be failing in hydra since 2024-07-28 10:31:11

### Notify maintainers

No maintainers, adding folks who have touched this at some point:

@Trundle @trofi @NickCao 

### Metadata

(fails on hydra, but also fails for me locally, including info on my machine)

```console
cody@u3 nixpkgs % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336344
