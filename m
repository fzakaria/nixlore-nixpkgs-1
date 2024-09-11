From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python-pymssql
Date: Wed, 11 Sep 2024 13:34:15 +0000
Message-ID: <341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341194
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

pymssql is a Python library providing a DB-API interface to Microsoft SQL Server.

There is already a `pymssql` attribute listed in `python-aliases.nix`, but it throws "pymssql has been abandoned upstream" with a comment saying this was added in 2020. The pymssql PIP PyPI package at https://pypi.org/project/pymssql/ has had updates in the past month, however, so I think this isn't (or at least is no longer) true.

**Metadata**

* homepage URL: https://pypi.org/project/pymssql/ / https://pymssql.readthedocs.io/en/latest/
* source URL: https://github.com/pymssql/pymssql
* license: LGPL 2.1
* platforms: I _assume_ it's supported anywhere Python is supported…

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341194
