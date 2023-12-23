From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfig: lines not visible while drawing them
Date: Sat, 23 Dec 2023 08:21:55 +0000
Message-ID: <276241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276241
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After I upgraded to nixos-23.11 I have several issues with `xfig`. For example when I try to draw a polygon, the segments are not visible while drawing, making it very difficult to draw anything.
Also, when I group objects, the corners of the bounding box are not visible anymore. This makes it very difficult to select them for any operation.

I suspect this is not an issue of `xfig` per se. I've tried compiling previous versions of `xfig` that I did use in the past without problems, and they now show the same problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `xfig`
2. try to draw a polygon

### Expected behavior
The normal behavior is to see polygon segments while drawing with one end following the mouse.

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers
@LeSuisse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.2130.d65bceaee0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(beffa): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276241
