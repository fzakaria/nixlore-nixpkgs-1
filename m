From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pymatting
Date: Sat, 27 Jan 2024 01:12:27 +0000
Message-ID: <284148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284148
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python311Packages.pymatting*

### Build log

```
python3.11-pymatting> Running phase: patchPhase
python3.11-pymatting> applying patch /nix/store/32yc7hnc4nlqzdv2yx5kax4lq94cm5k7-01-kdtree-signature.patch
python3.11-pymatting> patching file tests/test_kdtree.py
python3.11-pymatting> Reversed (or previously applied) patch detected!  Assume -R? [n]
python3.11-pymatting> Apply anyway? [n]
python3.11-pymatting> Skipping patch.
python3.11-pymatting> 1 out of 1 hunk ignored -- saving rejects to file tests/test_kdtree.py.rej
```

### Notify maintainers

@blaggacao 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284148
