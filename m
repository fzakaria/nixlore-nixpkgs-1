From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opam
Date: Fri, 01 Dec 2023 22:38:12 +0000
Message-ID: <271537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271537
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build opam

### Build log
https://gist.github.com/leana8959/4875a175e2cdec3adcbda81889ef4126

### Additional context
It seems to be a linking problem, might be related with the fact that I'm on darwin.

### Notify maintainers
@henrytill 
@marsam

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```


Thank you !!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271537
