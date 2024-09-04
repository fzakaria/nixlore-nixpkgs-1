From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: XnViewMP Image and Video management
Date: Wed, 04 Sep 2024 21:42:08 +0000
Message-ID: <339634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339634
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
XnView MP is a versatile and powerful photo viewer, image management, image resizer.

XnView MP is an image browser, viewer, manager, and converter which runs on multiple platforms like Windows, MacOS, and Linux. MP stands for Multi Platform.

Uses cataloguing and rating feature that can optionally write to a XMP file. [See here](https://www.xnview.com/wiki/index.php/Cataloging_Features_in_XnView_MP).

XnViewMP  now supports playback of video media so it can double as a video management tool as well.

Options for module:
- set configuration file path - xnview.ini
- set thumbnail path - Thumbs.db
- set database path - XnView.db
- AppImage -> portable mode
  To run an AppImage as portable, the module needs to generate two folders `${pname}.config` and `${pname}.home` in the same directory path as the .AppImage binary. Then once the program opens, files should be automatically stored in path `{pname}.home/.xnviewmp`.

**Metadata**

Edit:
- Changed URL to point directly to tarball with versioning number.
- Link to related package for ArchLinux which could be helpful. https://aur.archlinux.org/packages/xnviewmp

* homepage URL: https://www.xnview.com/en/xnviewmp/
* source URL: https://download.xnview.com/old_versions/XnView_MP/
* bug tracker URL: https://www.xnview.com/mantisbt/view_all_bug_page.php
* license: freeware
* platforms: unix, linux, darwin, windows

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339634
