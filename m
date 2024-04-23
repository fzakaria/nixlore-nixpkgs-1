From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcmanfm-qt: no window class name provided to `hyprland` window manager
Date: Tue, 23 Apr 2024 20:00:35 +0000
Message-ID: <306366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306366
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since https://github.com/NixOS/nixpkgs/pull/305107 `pcmanfm-qt` doesn't provide a window class name to `hyprland` anymore. The class  name is `""`.

### Steps To Reproduce
1. Set `programs.hyprland.enable = true;` and install `lxqt.pcmanfm-qt`
2. Run `pcmanfm-qt` in a `Hyprland` session and check for its window classname with `hyprctl clients`

### Expected behavior
Window class name is `pcmanfm-qt` as before.

### Notify maintainers
@romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05pre615148.6143fc5eeb9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306366
