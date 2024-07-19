From: "kidq330" <kidq330@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [gnome-boxes][NixOS Installer] 'The screen is too small to display the installer'
Date: Fri, 19 Jul 2024 20:53:14 +0000
Message-ID: <328520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328520
X-GitHub-Login: kidq330
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to spin up a new NixOS 23.11 (GNOME Installation CD) VM on Ubuntu using gnome-boxes, the installer greets me with the warning: 'The screen is too small to display the installer'. Despite going to settings and changing resolution to 1920x1080, the warning remains.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On Ubuntu 22.04, using gnome-boxes, create a NixOS vm by choosing the `NixOS 23.11 (GNOME Installation CD)` image
2. Choose the standard installer

### Expected behavior
No warning, or warning disappears when changing screen resolution / installer window size

### Screenshots
![Screenshot from 2024-07-19 22-50-45](https://github.com/user-attachments/assets/e9dd60ba-f142-4402-b93f-8a5b6d720184)

### Metadata

```console
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.96, NixOS, 23.11 (Tapir), 23.11.7870.205fd4226592`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.11.7870.205fd4226592"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328520
