From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tzdata
Date: Wed, 06 Mar 2024 08:45:30 +0000
Message-ID: <293705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293705
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build -L --rebuild --no-link github:nixos/nixpkgs/6c8f89faa9d1dbcae853a218c783fbe06d447507#tzdata`

### Build log

[tzdata.log](https://github.com/NixOS/nixpkgs/files/14507061/tzdata.log)

### Additional context

Breakage seems to be introduced by 6c8f89faa9d1dbcae853a218c783fbe06d447507

### Notify maintainers

@ajs124 @fpletz 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(endgame): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293705
