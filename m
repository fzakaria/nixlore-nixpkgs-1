From: "Pacho20" <Pacho20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: dcaenc
Date: Sun, 25 Aug 2024 06:26:33 +0000
Message-ID: <337175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337175
X-GitHub-Login: Pacho20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

dcaenc is an open-source implementation of the DTS Coherent Acoustics lossy audio codec. It can be used as a standalone package or as an ALSA plugin, providing a flexible solution for encoding audio in the DTS format.

**Metadata**

* homepage URL: https://gitlab.com/patrakov/dcaenc
* source URL: https://gitlab.com/patrakov/dcaenc
* license: lgpl21
* platforms: unix, linux

---

When building dcaenc as an ALSA plugin, be aware of the following issues that might be problematic:

* https://github.com/NixOS/nixpkgs/issues/6860
* https://github.com/NixOS/nixpkgs/issues/187308

---
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337175
