From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-desktop-portal
Date: Sun, 18 Aug 2024 13:56:10 +0000
Message-ID: <335612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335612
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *xdg-desktop-portal*

### Build log
```
xdg-desktop-portal> self = <tests.test_trash.TestTrash object at 0x7ffff5a138f0>
xdg-desktop-portal> portal_mock = <tests.PortalMock object at 0x7ffff59aa720>
xdg-desktop-portal> 
xdg-desktop-portal>     def test_trash_file_fails(self, portal_mock):
xdg-desktop-portal>         trash_intf = portal_mock.get_dbus_interface()
xdg-desktop-portal> >       with open("/proc/cmdline") as fd:
xdg-desktop-portal> E       PermissionError: [Errno 13] Permission denied: '/proc/cmdline'
xdg-desktop-portal> 
xdg-desktop-portal> tests/test_trash.py:29: PermissionError
```
### Notify maintainers

@jtojnar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.11 (Vicuna), 24.11.20240815.8b90819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335612
