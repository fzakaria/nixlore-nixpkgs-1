From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dkjson
Date: Wed, 02 Oct 2024 15:52:05 +0000
Message-ID: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a dkjson hash mismatch again.   
This tar.gz URL isn't linked on dkolf.de/dkjson-lua/ 's main page at all, only a single .lua file.
Looks like the lone .lua file version hasn't changed since it was uploaded in June, if the ETag / modified headers can be believed.

### Steps To Reproduce

Steps to reproduce the behavior:
1. build dkjson 2.8

### Build log

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c49771jmrva-dkjson-2.8.tar.gz.drv':
┃         likely URL: http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz
┃          specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
┃             got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
┣━ 1 Traces: -
```

Related: #334395 #334775

cc @teto @GaetanLepage 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345965
