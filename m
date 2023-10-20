From: "defini-tiv" <defini-tiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: f3d unstabe broken
Date: Fri, 20 Oct 2023 16:00:30 +0000
Message-ID: <262328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262328
X-GitHub-Login: defini-tiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When i try to launch, i get this error:

`f3d: error while loading shared libraries: libvtkInteractionWidgets.so.1: cannot open shared object file: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. install f3d unstable
2. try to launch the program

### Expected behavior
Program launches

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I dont konw if this matters, but i use nixos 23.05 but have f3d installed from unstable pkgs via my configuration.nix

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4407.80c1aab72515`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(ford): `"nixos-23.05, nixos-unstable"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4407.80c1aab72515`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(ford): `"nixos-23.05, nixos-unstable"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262328
