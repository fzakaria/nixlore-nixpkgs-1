From: "xiro-codes" <xiro-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warp terminal wayland
Date: Fri, 05 Apr 2024 18:30:50 +0000
Message-ID: <301902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301902
X-GitHub-Login: xiro-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Warp Terminal requires LD_LIBRARY_PATH to contain wayland libs to allow wayland support

### Steps To Reproduce
Steps to reproduce the behavior:
1. set env variable WARP_ENABLE_WAYLAND 1
2. launch

how I got it to work
https://app.warp.dev/block/piOjTikLERuFxOZjQ16DMW

### Notify maintainers
@emilytrau  @Enzime @imadnyc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301902
