From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvc
Date: Fri, 30 Aug 2024 00:38:08 +0000
Message-ID: <338285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338285
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build dvc

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/0jcvmcy5b3cjsjj34bq1zwikdxb9icj8-source.drv':
         specified: sha256-nKzMHVMaoDu/d1wMAxA2q8DHdwoIb7+YG/7AhAtRVEM=
            got:    sha256-FBn7u8XDnq3oxffLxRHwASd9uiRNMYrzOwzi/o9JZZo=
error: 1 dependencies of derivation '/nix/store/hz8k4b9agzxza6zwd0nhlylirx5wlf6z-python3.12-dvc-3.55.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ikcd5591hyzvd5wac7y69hbih4my6y8n-dvc-3.55.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ji5z6y0fxxz6jwcxcmcbr2q3zdvyvkai-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/02wgpgk7f2i2q31qv8ijazjivszn3qba-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0l8bysg1fbknq0jg9kcxlh25yn3y539z-home-manager-generation.drv' failed to build
```
### Additional context

another dvc hash error, i dont know why

### Notify maintainers

@CMCDragonkai @fabaff

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240828.217313b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fjcaf60i8xp6r02nfswphawac3fs35rj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338285
