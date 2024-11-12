From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix help links mangled
Date: Tue, 12 Nov 2024 23:06:40 +0000
Message-ID: <355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355548
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix help` outputs mangled links:
```
$ nix run github:NixOS/nixpkgs/master#nix help | head -n2
      | Warning 
      | This program is 8;;@docroot@/development/experimental-features.md#xp-feature-nix-commandexperimental8;; and its interface is subject to change.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:NixOS/nixpkgs/master#nix help`
2. Note that all links are mangled

### Expected behavior
Links should appear properly.

### Additional context
Not sure if this is a nixpkgs or nix issue.

### Notify maintainers
@Artturin
@edolstra
@lovesegfault

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241030.2d2a9dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/0z5aw6jjbjq9sqcd03gfa7zkk25nzwgc-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355548
