From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Battery drains quickly in s2idle sleep mode
Date: Wed, 27 Mar 2024 10:33:38 +0000
Message-ID: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Version < 255.6—as far as I understand 254 is not concerned, but I'm not 100% sure:

EDIT: after testing version 254.6 from 23.11, it seems that this bug IS present there unlike 255.6

EDIT: seems like the bug is unrelated to systemd, maybe an issue with the kernel?—of systemd is buggy and leads to sleep issues as reported upstream in https://github.com/systemd/systemd/issues/29938 This is solved now in master, but this change should be incorporated in the unstable branch (23.11 seems to use v254, which might not be concerned by this bug, but I'm not 100% sure)

Apparently, [I'm not the only one concerned](https://discourse.nixos.org/t/since-upgrade-my-laptop-does-not-go-to-sleep-when-closing-the-lid/42243/4) by this bug.

Btw, what it the cleanest way to solve this bug in the meantime? Can I just upgrade systemd with an overlay that changes the rev?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to sleep mode (tested after closing the lid of a laptop). Sometimes it works, sometimes it fails and the battery drops.

### Notify maintainers

@flokli @Kloenk

### Metadata

Running from b8697e57f10292a6165a20f03d2f42920dfaf973

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299464
