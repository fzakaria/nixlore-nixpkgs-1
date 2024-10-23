From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruff missing python library
Date: Wed, 23 Oct 2024 02:34:46 +0000
Message-ID: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The ruff packaging is missing the python library part (https://github.com/astral-sh/ruff/tree/main/python).

This is a dependency of packages like https://github.com/businho/pytest-ruff 

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build . -A ruff

### Expected behavior

Have `ruff/__main__.py` in one of the outputs

### Notify maintainers

@GaetanLepage @figsoda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350608
