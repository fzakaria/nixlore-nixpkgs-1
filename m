From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/build-support/writers/test.nix is dead code
Date: Fri, 29 Dec 2023 11:47:59 +0000
Message-ID: <277521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277521
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs/build-support/writers/test.nix` is not used by ofborg, and it's not immediately obvious how to even use it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to enact some change
2. Fail and get a comment stating that [something is broken](https://github.com/NixOS/nixpkgs/pull/277328#issuecomment-1871370117), despite eval passing.
3. ???
4. Get frustrated, close PR and give up.

### Expected behavior
Code changes tested in CI.

### Notify maintainers

@Lassulus 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277521
