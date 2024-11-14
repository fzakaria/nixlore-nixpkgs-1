From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprland: Default Invalid Session Entry
Date: Thu, 14 Nov 2024 13:45:55 +0000
Message-ID: <355912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355912
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
2 session entries are generated on login manager.
* Hyprland (systemd)
* Hyprland

Hyprland (systemd) is selected by **default** and it is buggy.
* No way to launch kitty or any terminal.
* `exec-once` is not working.
* Keybindings are not working.

Just `Hyprland` entry is working as expected.


## Steps To Reproduce

Steps to reproduce the behavior:

1. ```programs.hyprland.enable = true;```
2. reboot
3. Select `Hyprland (systemd)` session entry on boot. (Selected by **default** on my system).

## Expected behavior
* Regular Hyprland experience.

## Additional context
Happened after https://github.com/NixOS/nixpkgs/pull/354900 and related to [uwsm](https://wiki.hyprland.org/Useful-Utilities/Systemd-start/) session manager.

## Notify maintainers
@fufexan 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355912
