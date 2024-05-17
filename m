From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Pantheon 8
Date: Fri, 17 May 2024 14:13:42 +0000
Message-ID: <312449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312449
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.elementary.io/os-8-available-now/

Note that most Pantheon 8 updates are already landed via separate PRs, things are kept here mostly because it (or one of its dependencies) has breaking changes / has known critical issues, we will only land this PR when ready.

- You can check merged [package](https://github.com/NixOS/nixpkgs/commits/master/pkgs/desktops/pantheon) changes and [module](https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/services/x11/desktop-managers/pantheon.nix) changes.
- Or view list of pending [package](https://github.com/bobby285271/what-changed/blob/master/001-pantheon.md) changes.

**Testing:**

- Note that the Wayland session is still experimental.
- You might experience some wingpanel [issues](https://github.com/elementary/gala/issues?q=X11+Session+used+with+fractional+scale%3A+Too+small+proportion+of+top+panel) if you have hidpi screen.
- ~~You might experience crashes when setting "Hide dock" to "Never"~~.

**Major tasks:**

- Switchboard GTK4 port
- New dock
- Wayland session

Closes #237954.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312449
base-commit: 8b726d64e9d13afaad59484e540d6f673e958d49
