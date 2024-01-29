From: "MrHamel" <MrHamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How do I generate iPXE files of a flake?
Date: Mon, 29 Jan 2024 08:28:09 +0000
Message-ID: <284715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284715
X-GitHub-Login: MrHamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

No documentation exists for taking a flake and turning it into a series of iPXE boot files. I run the below commands, and I get the iPXE script (modified for my environment of course), kernel, and initrd. Another issue entirely is on boot, it panics saying "VFS: Unable to mount root fs..." and don't know what I'm doing wrong.

```
nix build --impure .\#nixosConfigurations.pxe.config.system.build.kernel .\#nixosConfigurations.pxe.config.system.build.netbootRamdisk .\#nixosConfigurations.pxe.config.system.build.netbootIpxeScript
```

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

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
GitHub: https://github.com/NixOS/nixpkgs/issues/284715
