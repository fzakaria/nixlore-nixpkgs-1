From: "luzpaz" <luzpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_freecad_0.21.2_=E2=86=92_1.0RC?=
Date: Wed, 11 Sep 2024 15:46:47 +0000
Message-ID: <341214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341214
X-GitHub-Login: luzpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: FreeCAD
- Latest released version: 1.0RC
- Current version on the unstable channel: 0.21.2
- Current version on the stable/release channel: 0.21.2
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@viric
@gebner
@AndersonTorres

### Relevant notes

* https://blog.freecad.org/2024/09/10/the-first-release-candidate-of-freecad-1-0-is-out/
* https://wiki.freecad.org/FreeCAD_1.0_Development_Cycle
* https://github.com/FreeCAD/FreeCAD/tree/releases/FreeCAD-1-0

**Expand to see list of minimum supported 3rd party library versions**
![Screenshot_20240911_120247](https://github.com/user-attachments/assets/9e1a0ee6-6866-4217-b0d7-ce3c24f63e0b)

It is unorthodox to request an RC (moving target) build but since there is 3rd party dependency complexity the thought of 'this may be a good moment to start porting FC to 1.0' on nix is relevant. The 1.0 release still has some release blockers. Perhaps the nix build will be ready in time for the 1.0 release if efforts start now?

Related:
* #284524

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341214
