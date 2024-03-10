From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Enable intel-xe-kmd for mesa
Date: Sun, 10 Mar 2024 18:30:04 +0000
Message-ID: <294788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294788
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Enable intel-xe-kmd for mesa**

Hey it would be great if the intel xe kernel module support could be enabled for mesa.
Normally I would just override the derivation but sadly my computer is not powerful enough
to rebuild all of the dependent packages (nameley webkit and chromium) in a reasonable amount
of time (my RAM and SWAP completely fills up).
I haven't investigated it any further but I believe adding "-Dintel-xe-kmd=enabled" to meson flags should do the trick.

**Metadata**

* source URL: https://gitlab.freedesktop.org/mesa/mesa
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294788
