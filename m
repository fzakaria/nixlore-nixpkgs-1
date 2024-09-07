From: "computerscience-person" <computerscience-person@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hvplot 0.10.0
Date: Sat, 07 Sep 2024 01:17:01 +0000
Message-ID: <340231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340231
X-GitHub-Login: computerscience-person
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add in nix shell
```nix
      pkgs.mkShell {
        packages = with pkgs; [
          python3Packages.hvplot
        ];
      };
```
### Build log
```
 error: pyct-0.5.0 not supported for interpreter python3.12
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/virus-free/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/virus-free/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/virus-free/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/virus-free/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/virus-free/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nklmprvqqk3afpn6cbxsdgfz4gfpw1pw-lix-2.91.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/virus-free/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340231
