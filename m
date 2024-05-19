From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Session hangs when logging in too fast after boot
Date: Sun, 19 May 2024 01:20:05 +0000
Message-ID: <312772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312772
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I boot my machine and login in a very short time, gdm hangs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Change your password to something very short so you can login quickly
2. reboot your machine, and login as fast as possible at the time you see the gdm login screen
3. gdm hangs

### Expected behavior
gdm should not hang

### Additional context
It seems that this problem has the same root cause with https://github.com/NixOS/nixpkgs/issues/103746. [This workaround](https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229) fixes this issue for me.

### Notify maintainers
@bobby285271 @hedning @jtojnar @dasj19 

### Metadata
```
> $ nix-shell -p nix-info --run "nix-info -m"                                             
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.0, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312772
