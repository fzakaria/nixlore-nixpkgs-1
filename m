From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xemu: use provided desktop file
Date: Tue, 14 May 2024 12:20:00 +0000
Message-ID: <311640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311640
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Generated desktop file for [xemu](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/xe/xemu/package.nix) package is missing categories. It can be easily solved by adding `install -Dm644 -T ../ui/xemu.desktop $out/share/applications/xemu.desktop` to `installPhase` and deleting `desktopItems` list. I tested it, it works. But perhaps it would be better to patch desktop file to use /nix/store path as I saw other people do.

### Expected behavior
It would be better to use provided desktop file, or at least recreate it.

### Additional context
It is not a bug, but rather improvement request. I need categories set for my desktop, and it would be nice to have them out of the box. And I think it is better to use provided desktop file instead of creating a new one if possible.

### Notify maintainers
@AndersonTorres 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311640
