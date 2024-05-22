From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] Build failure: coreutils (shred test failure on bcachefs)
Date: Wed, 22 May 2024 14:54:05 +0000
Message-ID: <313700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313700
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Switch to the `staging` branch (31311bf6910f0c55437924277659a845c9667a1d at the moment)
2. `nix-build -A coreutils`

### Build log

<https://gist.github.com/Jayman2000/73ce990a6da460a9ba6b057ce6198d2d>

### Additional context

This bug is blocking me from reporting another bug. At the moment, [I think that there’s a bug with the update script for `staging`’s version of the `git` package](https://github.com/NixOS/nixpkgs/pull/312211#pullrequestreview-2063838736). I can’t try to reproduce that bug at the moment because `coreutils` fails to build.

### Notify maintainers

@dasJ

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 23.11 (Tapir), 23.11.7224.a8695cbd09a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313700
