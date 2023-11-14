From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immersed-vr from unstable fails to run
Date: Tue, 14 Nov 2023 09:17:51 +0000
Message-ID: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running immersed-vr from unstable I get the following error output:

```
ps: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p immersed-vr --run immersed-vr`

### Expected behavior
Expecting the app to start and open its GUI.

### Notify maintainers

@haruki7049

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.4720.78f3a4ae19f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(martin): `"home-manager-23.05.tar.gz, nixos-23.05, nixpkgs-unstable"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267408
