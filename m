From: "ftrojahn" <ftrojahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: urbackup-client usage
Date: Wed, 27 Dec 2023 12:58:58 +0000
Message-ID: <277101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277101
X-GitHub-Login: ftrojahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

In #140504 the urbackup-client has been introduced and later on updated. But it seems not configured,
on a usual Debian installation I have at least /etc/default/urbackupclient as config file, an urbackupclientbackend.service running and lots of other files in /usr/local/var/urbackup. Or in /var/urbackup depending on installation method.
Other users asked for solutions on Reddit and NixOS discourse forum, too.

## Proposal

Add sample setup instructions, please. Or, would it be possible to prepare the systemd service including the missing config and other files?

There are some installation instructions here: https://www.urbackup.org/client_debian_ubuntu_install.html
and in the aur arch package, which is managed here: https://github.com/funilrys/aur-urbackup2-client/blob/master/PKGBUILD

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
GitHub: https://github.com/NixOS/nixpkgs/issues/277101
