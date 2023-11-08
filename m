From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heygpt 0.4.1
Date: Wed, 08 Nov 2023 01:45:01 +0000
Message-ID: <266166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266166
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs/nixos-unstable#heygpt`

### Build log

```
$ nix build nixpkgs-unstable\#heygpt
error: hash mismatch in fixed-output derivation '/nix/store/q7fj9z13pcj9fij6mazyfkccmd6hlc83-source.drv':
         specified: sha256-gTyjj7NND5IYtnXhc454cWSzhAE+DwfPRGEWrHH+GNM=
            got:    sha256-oP0yIdYytXSsbZ2pNaZ8Rrak1qJsudTe/oP6dGncGUM=
error: 1 dependencies of derivation '/nix/store/skbzjy97lwcbpzkr677ivl1j29bswsm4-heygpt-0.4.1.drv' failed to build
```

### Additional context

Posting on behalf of someone who was asking for help on Discord.

### Notify maintainers

@aldoborrero

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230604.e7603eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266166
