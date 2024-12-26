From: "devinrsmith" <devinrsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: virtnbdbackup
Date: Thu, 26 Dec 2024 20:10:09 +0000
Message-ID: <368401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368401
X-GitHub-Login: devinrsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Backup utility for Libvirt / qemu / kvm supporting incremental and differential backups + instant recovery (agentless)

Note: I took a quick stab at trying to get this built locally but couldn't figure it out (not the most experienced Nix builder yet). Looks like it's a python package that mainly depends on https://pypi.org/project/libvirt-python/ (which I was not able to figure out how to build).

## Metadata

* homepage URL: http://libvirtbackup.grinser.de/
* source URL: https://github.com/abbbi/virtnbdbackup
* license: GPL-3.0
* platforms: linux

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368401
