From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: namePrefix ignored by buildPythonPackage
Date: Mon, 18 Dec 2023 09:03:17 +0000
Message-ID: <275160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275160
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you try to build a Python package with `buildPythonPackage` and provide `namePrefix = "";`, the package name still gets prefixed by `python3.xx-`.

I'm using `buildPythonPackage` through poetry2nix, so I cannot choose `buildPythonApplication` instead.

### Steps To Reproduce

1. Pick any `buildPythonPackage` Python package
2. add `namePrefix = ""`
3. `nix build` it
4. Observe the name being unchanged

### Expected behavior

`namePrefix` should be taken into account.

### Notify maintainers

@FRidh 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275160
