From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qadwaitadecorations doesn't work under Sway
Date: Thu, 04 Jul 2024 10:01:49 +0000
Message-ID: <324525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Under Sway environment qadwaitadecorations plugins don't load

### Steps To Reproduce
Steps to reproduce the behavior:
1. environment.systemPackages = with pkgs; [ qadwaitadecorations qadwaitadecorations-qt6 ];
2. environment.variables.QT_WAYLAND_DECORATION = "adwaita";
3. qt.enable = true;

### Expected behavior
Plugin is loaded, theme applied

### Additional context
When running `env QT_DEBUG_PLUGINS=1 <app>` there is no trace of loading wayland-decoration-client/libqadwaitadecorations.so

### Notify maintainers

@SamLukeYes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324525
