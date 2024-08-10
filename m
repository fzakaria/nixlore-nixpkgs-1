From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvc
Date: Sat, 10 Aug 2024 17:54:16 +0000
Message-ID: <333739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333739
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build dvc

### Build log

[hydra can produce](https://hydra.nixos.org/build/269005775)
actually it is hash problem.
error from my nixos:
```
error: hash mismatch in fixed-output derivation '/nix/store/is66mgpjqa72yiayf1jkwvdy7rrbcjzj-source.drv':
         specified: sha256-YX65jAkM0LFFtKf+MX0w1BfhyR2Dzr5Vpwxl2jJ/GGw=
            got:    sha256-Xxg5OfRYRvblLeEdbPdeMEoQe9NF40oBZZoTgEmHWok=
error: 1 dependencies of derivation '/nix/store/kscd85h40w2dcib69kl3ir4z2zdib56c-python3.12-dvc-3.53.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75fiqgpd8hkr68bxwzgfnm6nixcxdd0l-dvc-3.53.1-fish-completions.drv' failed to build
```

### Notify maintainers

@CMCDragonkai @fabaff 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240808.d7f5a4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3dlb2y49a6f7p0yfv9rzswj658jljdfa-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333739
