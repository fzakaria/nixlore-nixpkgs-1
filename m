From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.xserver.xkb.extraLayouts` not working well with `fcitx5` in `hyprland`
Date: Thu, 14 Dec 2023 17:53:37 +0000
Message-ID: <274268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274268
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In `xfce` and `gnome`,  the added `services.xserver.xkb.extraLayouts` can be chosen in `fcitx5-configtool` and use it without any issue.
But only in `hyprland`, the extralayouts can also be chosen in `fcitx5-configtool`. However when I switch to that extra layout in `fcitx5` and start typing, it is just typing as standard us qwerty layout.
Other built-in layouts, such as colemak, can also be chosen and working fine.

I think it has something to do with the custom `$XKB_CONFIG_ROOT` variable set in `services.xserver.xkb.extraLayouts` but I am not sure.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...Start `hyprland`
2. ...Run `fcitx5`
3. ...Switch to the XKB extralayout
4. ...Typing us qwerty instead

### Expected behavior
Should be typing with the predefined extra layout.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274268
