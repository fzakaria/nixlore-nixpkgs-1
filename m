From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.gateway
Date: Sun, 05 May 2024 21:30:50 +0000
Message-ID: <309383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309383
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *jetbrains.gateway*

Just added `jetbrains.gateway` to my `home-manager` module. I'm using flakes.

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/6l56mpi0bcbsjbd14aqjs9r89zkz82mj-JetBrainsGateway-2024.1.1.tar.gz.drv':
         specified: sha256-L9hh1vyRgVRm/B87K70hd+VfHqLAhvoQz5ed53PZzAY=
            got:    sha256-2D33Hay41xzXr2ygYme3AGuRctEhsxaoo61B23yHAZM=
```
### Additional context

Should be easy to fix, but I haven't done this before. Would appreciate a little guidance.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - channels(dan): `""`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309383
