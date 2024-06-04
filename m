From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module option request: configuring weston for SDDM
Date: Tue, 04 Jun 2024 17:40:44 +0000
Message-ID: <317253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317253
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I've determine a way to rotate the SDDM Wayland login display with Weston documented here https://github.com/crftbt/NixOSSDDMWaylandRotate/. Is there a better way to do this? Ideally a services.weston.config or something similar to modify the existing weston.ini would remove the need for a rw copy of the weston.ini.

**Metadata**

* homepage URL: https://gitlab.freedesktop.org/wayland/weston
* source URL: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/window-managers/weston/default.nix#L74
* license: mit
* platforms: i686-linux, aarch64-linux, x86_64-linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317253
