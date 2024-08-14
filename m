From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvc
Date: Wed, 14 Aug 2024 09:25:55 +0000
Message-ID: <334575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334575
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build dvc

### Build log
[hydra can reproduce](https://hydra.nixos.org/build/269256026)
```
error: hash mismatch in fixed-output derivation '/nix/store/diwncb8bczxz6021vah2x6is9wib6102-source.drv':
         specified: sha256-tC1Uv0EQZc0G4Eub98c/0mOp+haQPiQFGErQiRK0Gcw=
            got:    sha256-5akMXeHpj7LXhUGxpKLgp4p9WDhRcRRfisILsS1f9kM=
error: 1 dependencies of derivation '/nix/store/qmmqn6fsca47d13yzqi30jvh2scdvbpl-python3.12-dvc-3.53.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6lm4fffbk3hn65vx9gahblvp2njjigis-dvc-3.53.2-fish-completions.drv' failed to build
```

### Notify maintainers
@CMCDragonkai @fabaff 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240811.ea01bec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n5phl27vj24rc5vxpgj7sqkgsdj80w1y-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334575
