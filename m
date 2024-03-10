From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd: add options to configure individual modular daemons
Date: Sun, 10 Mar 2024 15:46:19 +0000
Message-ID: <294763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294763
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Libvirt is moving toward modular daemons architecture. It would be nice to opt out of the monolith `libvirtd` daemon.

## Proposal

These options can be added:
* **virtualisation.libvirtd.enableDaemons** is a list of modular daemons to be enabled. With the default `[ ]`, the monolith `libvirtd` daemon will be enabled.
* **virtualisation.libvirtd.\<name\>.extraConfig** for customization of each modular daemon.

## Technical details

Reference: https://libvirt.org/daemons.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294763
