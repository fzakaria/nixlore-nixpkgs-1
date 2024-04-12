From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma6 lock-screen: virtual keyboard not working
Date: Fri, 12 Apr 2024 05:18:35 +0000
Message-ID: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At the plasma6 lock-screen, the virtual keyboard (button on the bottom left) is not working (Wayland or X11 doesn't matter).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable plasma6 in your configuration with `services.desktopManager.plasma6.enable = true;` in nixos-unstable
2. Reboot and see the lock-screen
3. Try to click the virtual keyboard on the bottom left, nothing seems to happen (works in plasma5)

### Expected behavior

Upon clicking the virtual keyboard button, a virtual keyboard shows up to enter the password, just like in plasma5.

### Notify maintainers

Something for you, @K900?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240403.08b9151`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303526
