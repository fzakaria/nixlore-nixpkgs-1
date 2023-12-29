From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Double Commander (pkgs.doublecmd) will not mount drives when clicked on bar and will not display filetypes icons in folders
Date: Fri, 29 Dec 2023 15:42:43 +0000
Message-ID: <277556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277556
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When select/click unmounted (greyed out) drive icon on top mount/drive list will get "Disk is not available" message, also when right click on the icon and select mount, nothing happens.
Also you cannot unmount declaratively mounted drives, only can unmount drives mounted other way like using tray icon "Disk and Devices" in KDE.

Double Commander also isn't using xdg.mime file-types, it's only displaying flew icons like archives.
It does displays question marks on known to system file-types.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Install NixOS with KDE DE
2. Add pkgs.doublecmd to environment packages, rebuild
3. try click/mount usb or internal greyed out, unmounted disk
and for icons, just browse document, different types.

### Expected behavior
Drives to mount and file types display as on any other distro.

### Screenshots
If applicable, add screenshots to help explain your problem.
![doublecmd](https://github.com/NixOS/nixpkgs/assets/155175728/0d085de6-eacb-4909-9dd1-9209d66eb626)

### Additional context
Someone suggested that the program could be incorrectly packaged.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ nix-shell -p nix-info --run "nix-info -m"                                                                                        ✔  100  15:41:24 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.2217.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277556
