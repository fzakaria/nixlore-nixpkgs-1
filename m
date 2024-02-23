From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error pantum-drivers upgrade
Date: Fri, 23 Feb 2024 14:30:25 +0000
Message-ID: <290897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290897
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error pantum-driver upgrade.

### Steps To Reproduce
1. nixos-rebuild switch --upgrade-all

### Expected behavior
nixos upgrade successfully

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
error: builder for '/nix/store/1qgvnxg9xgv70lz61h73sq9ih8v96wcp-source.drv' failed with exit code 1
copying path '/nix/store/iykw3w3206f7ci7gc8qnmsda740a10vk-gtk+3-3.24.41' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/ad23l0iwccad5790nasyb0hvqj8l2b77-pantum-driver-1.1.84.drv' failed to build
copying path '/nix/store/db67q833d825zjprgj1xncl97fmbny5m-sox-unstable-2021-05-09-lib' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/izn2pppkpl4l1sqlrrl9ddphz41ngqnb-X-Restart-Triggers-systemd-udevd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7si0rsds6vbxpy0ya6rhl6pyiq061fi7-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iw0bk4bxp8968w2i3jb794ixv7br3mkd-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gdn69954pz2msgp1jixj0g1vqplyja60-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wdyk0978k2w96mybw4kvha486ma86917-system-path.drv' failed to build
building '/nix/store/0wlaq1qj261kiblg32iv7m0m53710rk2-unit-network-setup.service.drv'...
building '/nix/store/7cwz981pi621w3r60jwld37fffkvzax1-unit-nfs-blkmap.service.drv'...
building '/nix/store/sl5dlh510l58z1dh1kxwkyp8an6v6krs-unit-nfs-idmapd.service.drv'...
building '/nix/store/9kgczbk6hrqhqlg6786p1syssg5152ks-unit-nfs-mountd.service.drv'...
error: 1 dependencies of derivation '/nix/store/m8xb8jpmnhfpynbdj7va3fpcs36qvdzp-nixos-system-<name>-23.11.4621.3cb4ae6689d2.drv' failed to build
```
### Notify maintainers
@deinferno

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 23.11 (Tapir), 23.11.4248.01885a071465`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290897
