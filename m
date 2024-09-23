From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Mon, 23 Sep 2024 18:55:13 +0000
Message-ID: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Digital Clock widget in the plasma status bar shows a calendar when clicked, but the option to show calendars from the KDE PIM suite is missing.

### Steps To Reproduce
```
services.desktopManager.plasma6.enable = true;
programs.kde-pim = {
  enable = true;
  kmail = true;
  kontact = true;
  merkuro = true;
};
```
### Expected behavior
If `programs.kde-pim.enable = true;`, the KDE PIM event source should be listed in available plugins for the calendar of the Digital Clock widget. Or at the very least if Merkuro is also enabled via the corresponding module option.

### Screenshots
![image](https://github.com/user-attachments/assets/e44d0ade-bc48-4337-ad5c-32440336834f)

### Notify maintainers

@K900

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/1c1580lym6lyjyrc8hidmdrp21zzxwp8-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/1c1580lym6lyjyrc8hidmdrp21zzxwp8-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/nix/store/1c1580lym6lyjyrc8hidmdrp21zzxwp8-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/rfr8ffp1nkli4nlhy2a8pxcqn02gbly8-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/w33p3hrwxdj129sjbzbbqlc7x9f75xsh-baloo-6.6.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/15q4w2423rnnxxqfbl0mrsjgbpikziik-lix-2.91.0/share`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344025
