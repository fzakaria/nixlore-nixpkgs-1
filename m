From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Konsole colorscheme and profiles shown twice
Date: Sun, 12 Nov 2023 00:04:43 +0000
Message-ID: <266938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266938
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every colorscheme and profile in the package directory "pkgs.libsForQt5.ksonole/share/konsole/" is shown twice in konsole.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install pkgs.libsForQt5.konsole
2. look at the colorshemes in the profile settings
3. there should be every colorsheme twice

### Expected behavior
There should every colorscheme only once.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/43136984/bce6374f-d1a8-43b2-a311-21a0b0625f8e)

### Additional context
I think it is because it found the profile/colorsheme in "/nix/store/.../share/konsole/" and in "/run/current-system/sw/share/konsole/.

### Notify maintainers
@ttuegel

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266938
