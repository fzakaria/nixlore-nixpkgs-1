From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.qcodes specifies version 0.0 in METADATA
Date: Sun, 11 Feb 2024 23:16:42 +0000
Message-ID: <288158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix-build -A python311.pkgs.qcodes
$ cat result/lib/python3.11/site-packages/qcodes-0.0.dist-info/METADATA
Metadata-Version: 2.1
Name: qcodes
Version: 0.0
Summary: Python-based data acquisition framework developed by the Copenhagen / Delft / Sydney / Microsoft quantum computing consortium
...
```
This breaks qcodes-contrib-drivers.

### Notify maintainers
@evilmav 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288158
