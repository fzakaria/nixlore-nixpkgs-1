From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: conda 4.11.0 -> 24.5.0
Date: Mon, 08 Jul 2024 19:08:08 +0000
Message-ID: <325622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325622
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `conda` package is using conda 4.x
https://github.com/NixOS/nixpkgs/blob/194846768975b7ad2c4988bdb82572c00222c0d7/pkgs/tools/package-management/conda/default.nix#L34

But the [python311Packages.conda](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=conda) package is on 24.x

https://github.com/NixOS/nixpkgs/blob/194846768975b7ad2c4988bdb82572c00222c0d7/pkgs/development/python-modules/conda/default.nix#L30

**Metadata**

Following the recommended `conda` use here:
https://wiki.nixos.org/wiki/Python#Using_conda

It says I should use the conda package. But I am getting warnings when using it, that it is out of date.

**Maintainers**
@jluttine
@bhipple

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325622
