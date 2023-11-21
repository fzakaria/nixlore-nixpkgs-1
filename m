From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gphotos-sync
Date: Tue, 21 Nov 2023 15:18:29 +0000
Message-ID: <268981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268981
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. upgrade to revision e4ad989506ec7d71f7302cc3067abd82730a4beb
1. build `gphotos-sync`

### Build log

```
> nix log /nix/store/vqwvb591jnapxhb24n5ls0plriqlanv1-python3.11-plum-py-0.8.6.drv
```

[log.txt](https://github.com/NixOS/nixpkgs/files/13421238/tmp.7xpvInZoBE.txt)

error: 1 dependencies of derivation '/nix/store/v0fphjbzygav12r5y5hwd34d7prk5x8r-python3.11-exif-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bavb5fsx8za5v29qpbbsr4gpaqb9dff4-gphotos-sync-3.1.2.drv' failed to build

### Notify maintainers

- @dnr

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231114.bf744fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/kcmipm57ph9bpzz8bs80iiijiwbyzwy3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268981
