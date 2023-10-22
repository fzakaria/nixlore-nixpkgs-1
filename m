From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Czkawka missing .desktop file for GUI
Date: Sun, 22 Oct 2023 03:30:08 +0000
Message-ID: <262665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262665
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When Czkawka is installed via home-manager, no .desktop files are made for the GUI part of the application, meaning you have to run `czkawka_gui` from the terminal to run the application.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Czkawka, i.e.
```nix
home.packages = [
  pkgs.czkawka
]
```
2. Search for a .desktop file for Czkawka, `sudo find / -name "*.desktop" | grep "czk"`

### Expected behavior
A desktop file should be there so you can open the Czkawka GUI from things like an application launcher.

### Additional context
Along with this request, I'm providing three files from the czkawka-git package I got from the AUR in the hopes that it might help:
1. The .desktop file they provided, with .txt appended to the filetype to share on Github
2. The 128x128 png icon they provided, renamed with 128x128 appended to the name
3. The 64x64 png icon they provided, renamed with 64x64 appended to the name

I'm not sure if these would get used in nixpkgs, but figured it wouldn't hurt to provide them.

### Notify maintainers

@yanganto @0x4A6F

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(kody): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
[com.github.qarmin.czkawka.desktop.txt](https://github.com/NixOS/nixpkgs/files/13062298/com.github.qarmin.czkawka.desktop.txt)
![com github qarmin czkawka128x128](https://github.com/NixOS/nixpkgs/assets/43708421/13f12d1d-f790-4f30-af91-7caee8d3f1fc)
![com github qarmin czkawka64x64](https://github.com/NixOS/nixpkgs/assets/43708421/a8be7c89-7430-47e3-9091-7c6528041a67)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262665
