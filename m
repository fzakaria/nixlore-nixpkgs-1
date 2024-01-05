From: "sents" <sents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Add documentation for `/run/currents-system/sw` and `environment.pathsToLink` to NixOS manual
Date: Fri, 05 Jan 2024 17:18:17 +0000
Message-ID: <278966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278966
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When adding packages to `environment.systemPackages` not all relevant directories get automatically linked into `/run/current-system/sw`. For example adding a sound font does not automatically include `/share/soundfonts`.
The option `environment.pathsToLink` can  be used to link additional paths, but currently it is hard to find out about this option

Right now a lot of users might not notice because the modules of most desktop environments include `/share` (see  #47173),
but if that issue should be resolved a lot more people will have to find out about this.
## Proposal

Add a section in the NixOS manual explaining the purpose of `/run/current-system/sw` and about adding paths
with `environment.pathsToLink`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/278966
