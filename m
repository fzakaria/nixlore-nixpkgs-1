From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bear fails with erro
Date: Mon, 18 Dec 2023 07:49:24 +0000
Message-ID: <275145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
bear is unable to produce compile_commands.json, fails with GLIBC error

### Steps To Reproduce
Steps to reproduce the behavior:
executing` bear -- make all` inside a nix results in the following error
`/usr/bin/env: /lib/x86_64-linux-gnu/libc.so.6: version 'GLIBC_2.38' not found (required by /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib/libstdc++.so.6)`


### Notify maintainers
@babariviere 
@alyssais 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info
copying path '/nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos-23.11-23.11, nixpkgs"`
 - channels(ah): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275145
