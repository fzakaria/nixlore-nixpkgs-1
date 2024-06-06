From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: atticd
Date: Thu, 06 Jun 2024 12:25:27 +0000
Message-ID: <317732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317732
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Attic is a self-hostable Nix Binary Cache server backed by an S3-compatible storage provider. It has support for global deduplication and garbage collection.

**Metadata**

* homepage URL: https://docs.attic.rs/
* source URL: https://github.com/zhaofengli/attic
* license: apache2
* platforms: Linux

---

While the attic client program is packaged as part of nixpkgs this is not the case for the other attic binaries atticd and atticadm. While trying to install attic on a low-memory ARM-system I hit the resource limits with the attic build process. Packaging as part of nixpkgs would allow for the binary to be cached while the nixos module may still be out-of-tree as part of the attic flake.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317732
