From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: reverse sync nvidia
Date: Fri, 05 Apr 2024 14:26:57 +0000
Message-ID: <301859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301859
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Theres no real documentation about what reverse sync actually does!

Sync is explained, it uses your nvidia gpu for rendering and doesn't use your igpu.

Also offload mode is explained, with using your igpu and only rendering specified games/apps with your dedicated one. However you might not be able to unload the nvidia modules at runtime and turn off you gpu (not really documented on nix). And performance is worse that sync mode.

But why should I use reverse sync? It also renders with my igpu and implies offload. So what are the benefits? When and when not to use it? I only found people having problems with stuttering on X11 (I am using Wayland).

Please explain it to me and maybe add additional documentation for other people.

## Checklist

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
GitHub: https://github.com/NixOS/nixpkgs/issues/301859
