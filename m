From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312.pkgs.gensim
Date: Thu, 31 Oct 2024 12:35:31 +0000
Message-ID: <352593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352593
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-build -A python312.pkgs.gensim

### Build log
```
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyInt_As_PY_LONG_LONG’:
gensim/models/word2vec_inner.c:12812:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
12812 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c:12867:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
12867 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyInt_As_int’:
gensim/models/word2vec_inner.c:13046:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13046 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c:13101:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13101 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyInt_As_unsigned_PY_LONG_LONG’:
gensim/models/word2vec_inner.c:13242:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13242 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c:13297:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13297 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyInt_As_npy_uint32’:
gensim/models/word2vec_inner.c:13438:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13438 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c:13493:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13493 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyInt_As_long’:
gensim/models/word2vec_inner.c:13634:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13634 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c:13689:53: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
13689 |             const digit* digits = ((PyLongObject*)x)->ob_digit;
      |                                                     ^~
gensim/models/word2vec_inner.c: In function ‘__Pyx_PyIndex_AsSsize_t’:
gensim/models/word2vec_inner.c:14208:45: error: ‘PyLongObject’ {aka ‘struct _longobject’} has no member named ‘ob_digit’
14208 |     const digit* digits = ((PyLongObject*)b)->ob_digit;
      |                                             ^~
error: command '/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1
```
### Additional context

Build failed on latest master.

### Notify maintainers

- @jyp
- @mweinelt (pinging because you did a last bump)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-113-generic, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05.20230202.006c3bd"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352593
