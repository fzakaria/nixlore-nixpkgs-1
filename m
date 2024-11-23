From: "uwekamper" <uwekamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: crun-krun
Date: Sat, 23 Nov 2024 23:18:23 +0000
Message-ID: <358585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358585
X-GitHub-Login: uwekamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

krun is part of the crun project. It is a OCI container runtime that spawns an isolated, minimal KVM virtual machine when a container is started.

The `crun` main package is already packaged, see:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/cr/crun

The `krun` sub package though is not packaged, yet.

## Metadata

* homepage URL: https://github.com/containers/crun/blob/main/krun.1.md
* source URL: https://github.com/containers/crun/tree/main
* license: GPL-2.0, LGPL-2.1
* platforms: linux, podman

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358585
