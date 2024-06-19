From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] major updates, python 3.12 as default - 2024-06-19
Date: Wed, 19 Jun 2024 03:15:24 +0000
Message-ID: <320924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major update run for the python package set.
- We update the default interpreter `python3` to Python 3.12 for the 24.11 release cycle

#### Problematic packages which have been reverted
- cffsubr 0.3.0 needs patching similar to afdko
- pyproject-hooks 1.1.0 breaks setuptools 

#### Links
- [python-updates jobset](https://hydra.lossy.network/jobset/nixpkgs/python-updates)
- https://shells.darmstadt.ccc.de/~hexa/293.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320924
base-commit: 1766c845a88dd9d4f303b8c1f639e9f2ac2aa4a2
