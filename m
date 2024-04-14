From: "mikunimaru" <mikunimaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomacs: Switching images by mouse scrolling no longer works
Date: Sun, 14 Apr 2024 12:32:58 +0000
Message-ID: <304014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304014
X-GitHub-Login: mikunimaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The image switching function using mouse scroll does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Disable "mouse wheel zooms" check in settings.

### Expected behavior
The image switching function using mouse scroll is enabled.

### Notify maintainers
@AndersonTorres  @Mindavi

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240411.681d4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/2nfha9lmh3g5h4i91lpd898652sbmqh5-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304014
