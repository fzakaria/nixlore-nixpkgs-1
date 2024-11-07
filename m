From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aegisub: moonscript.so not found when trying to load any automation
Date: Thu, 07 Nov 2024 23:53:34 +0000
Message-ID: <354356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354356
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Loading any automation lua scripts with aegisub reports an error that `moonscript.so` cannot be found.

### Steps To Reproduce
Steps to reproduce the behavior:
0. touch /tmp/banana.lua
1. nix-shell -p aegisub --run 'aegisub'
2. nagigate automation > automation... > add > select /tmp/banana.lua

### Expected behavior
automations should work

### Notify maintainers

@AndersonTorres @wegank

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.13, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/run/current-system/nixpkgs`


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354356
