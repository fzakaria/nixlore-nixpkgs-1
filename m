From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: hostsblock
Date: Mon, 30 Oct 2023 08:05:24 +0000
Message-ID: <264311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264311
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The hostsblock readme explains to enable a provided systemd service.
I am new to Nix, and fail to understand how this is supposed to work, as the provided command reports that the service is not available.

Here is the nix expression: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/tools/misc/hostsblock/default.nix
And here are the services: https://github.com/gaenserich/hostsblock/tree/master/systemd
The README: https://github.com/gaenserich/hostsblock#archinstall

![Screenshot_20231030_090438](https://github.com/NixOS/nixpkgs/assets/6344099/04523335-abd7-4e97-8709-6dd10dab060c)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/264311
