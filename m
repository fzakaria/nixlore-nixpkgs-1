From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fractal "No apps available" when opening links.
Date: Wed, 21 Feb 2024 07:13:23 +0000
Message-ID: <290370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290370
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

### Describe the bug
When opening the links in Fractal, it always just says "No apps available"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Click on a link
2. Get popup

### Expected behavior
Should just open the link in the web browser

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/122896463/45bd7480-7eab-4201-8e21-ddcb472cfb0a)

### Additional context

`xdg-open example.com` works and all the mime apps should be set.
This is on Hyprland with `xdg-desktop-portal-gtk` and `xdg-desktop-portal-hyprland`.
Hyprland is from their flake.

*You can find my system flake [here](https://github.com/jh-devv/luminara)!*
*Respective modules:*
*- [github.com/jh-devv/luminara/modules/nixos/desktop/hyprland/default.nix](https://github.com/jh-devv/luminara/blob/32e1603f577ae643b2d8f6c29285f8703cd05758/modules/nixos/desktop/hyprland/default.nix)*
*- [github.com/jh-devv/luminara/modules/home/desktop/xdg.nix](https://github.com/jh-devv/luminara/blob/672a65360f4f81f974021310190967e5493d94e7/modules/home/desktop/xdg.nix)*

### Notify maintainers

@schuelermine @dtzWill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[jh-devv@luminara:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240216.5863c27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/bg5fbkfa5x53clcjf4p5p92k1l3w8x38-source`
```
---

Sincerely: jh-devv <jh-devv@jh-devv.com>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290370
