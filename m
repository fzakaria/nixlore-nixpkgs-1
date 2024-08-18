From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: `virtualisation.qemu.drives` is of type list, but has attributes
Date: Sun, 18 Aug 2024 04:40:41 +0000
Message-ID: <335508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335508
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
The option [`virtualisation.qemu.drives`](https://search.nixos.org/options?channel=24.05&show=virtualisation.qemu.drives&from=0&size=50&sort=relevance&type=packages&query=qemu.drives) is listed as having sub-options on search.nixos.org. However, both its listed type and [option declaration](https://github.com/NixOS/nixpkgs/blob/c3d4ac725177c030b1e289015989da2ad9d56af0/nixos/modules/virtualisation/qemu-vm.nix#L738) seem to agree that it is a list.

## Proposal
I don't have one. All of the `virtualisation.*` settings are frankly a headache to understand, and seem to not be documented thoroughly anywhere.
Maybe these sub-options really do exist and someone more knowledgeable than me can explain how to set them.

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335508
