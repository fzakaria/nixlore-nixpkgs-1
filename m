From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pomegranate with Numpy 2
Date: Mon, 16 Dec 2024 07:17:59 +0000
Message-ID: <365521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365521
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build `python3Packages.pomegranate.override { numpy = numpy_2; }` (the default version used soon)

(staging-next)

## Build log

Build Log
```
Error compiling Cython file:
------------------------------------------------------------
...

cpdef disable_gpu():
        global GPU
        GPU = False

cdef ndarray_wrap_cpointer(void* data, numpy.npy_intp n):
     ^
------------------------------------------------------------

pomegranate/utils.pyx:120:5: Function signature does not match previous declaration
```
## Additional context

## Metadata

## Notify maintainers

@rybern

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365521
