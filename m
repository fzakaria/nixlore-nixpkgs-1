From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.9 cannot be installed system wide
Date: Thu, 09 May 2024 10:09:10 +0000
Message-ID: <310302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310302
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

adding python39 in environment.systemPackages makes nixos-rebuild fail, because python39.doc fails to build and `documentation.doc.enable` defaults to `true`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `python39` to environment.systemPackages
2. nixos-rebuild

### Expected behavior
no build failure

### Additional context
can also be reproduced as nix-build -A python39.doc
A regression introduced in https://github.com/NixOS/nixpkgs/pull/230533

### Notify maintainers

cc @KAction @FRidh  involved in the creation of the build output https://github.com/NixOS/nixpkgs/pull/230533 

### Metadata
reproduced on 27c13997bf450a01219899f5a83bd6ffbfc70d3c (23.11) and 2f181d6f062e6bd0b794e7978a1ec56188be95bb (the commit introducing this doc output)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310302
