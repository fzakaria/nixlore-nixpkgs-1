From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 17:07:48 +0000
Message-ID: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**CS50-Python**
python3Packages.cs50

### Project description

CS50 library for Python

### Metadata

[gh:cs50/python-cs50]: https://github.com/cs50/python-cs50/ "This is CS50\'s library for Python."
[cs50.rtfd.io]: https://cs50.rtfd.io/libraries/cs50/python/ "CS50 Library for Python — CS50 Docs"

[pypi:cs50]: https://pypi.org/project/cs50/ "cs50 · PyPI"
[nixpkgs:libcs50]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/li/libcs50/package.nix#L29 "nixpkgs/pkgs/by-name/li/libcs50/package.nix at nixos-unstable · NixOS/nixpkgs · GitHub"
[search.nixos:cs50]: https://search.nixos.org/packages?&show=libcs50&query=cs50&channel=unstable "NixOS Search - Packages - cs50"

[gh:nixos/nixpkgs#?q]: https://github.com/NixOS/nixpkgs/issues?q=cs50 "libcs50: init at 11.0.2 by t-spr · Pull Request #234804 · NixOS/nixpkgs"

[gh-releases]: https://github.com/cs50/python-cs50/releases "Releases · cs50/python-cs50"
[pypi-files]: https://pypi.org/project/cs50/#files "cs50 · PyPI"

- pages:
    * docs URL: [cs50.rtfd.io]
    * source URL: [gh:cs50/python-cs50]
    * license: GPL-v3

- packages & distribution formats:
    * pypi URL: [pypi:cs50]
    * [gh-releases] (`tar.gz`, `zip`)
    * [pypi-files] (`tar.gz`, `whl`)

- systems:
    pypi, and python platform independent i think?  it worked on windows 10, & linux.

[stars]: https://github.com/cs50/python-cs50/stargazers
[forks]: https://github.com/cs50/python-cs50/forks
[watchers]: https://github.com/cs50/python-cs50/watchers

[i-stars]: https://img.shields.io/github/stars/cs50/python-cs50
[i-forks]: https://img.shields.io/github/forks/cs50/python-cs50
[i-watchers]: https://img.shields.io/github/watchers/cs50/python-cs50

[total]: https://img.shields.io/github/downloads/cs50/python-cs50/total.svg
[latest/total]: https://img.shields.io/github/downloads/cs50/python-cs50/latest/total.svg

[i-pypi]: https://img.shields.io/pypi/dm/cs50 "PyPI - Downloads"
[i-pepy]: https://static.pepy.tech/badge/cs50 "PyPI - Total Downloads"
[_]: https://img.shields.io/pepy/dt/cs50 "Pepy Total Downloads"
[i-gh]: https://img.shields.io/github/downloads/cs50/python-cs50/total "GitHub Downloads (all assets, all releases)"

[pepy]: https://pepy.tech/projects/cs50 "cs50 download stats"
[pypistats]: https://pypistats.org/packages/cs50 "PyPI Download Stats"
[sharex]: https://getsharex.com/downloads?repo=cs50/python-cs50 "Downloads - cs50 on ShareX"

- popularity:

    | .  | .  | .  | .
	|--- |--- |--- |---
	| Source Repo:
 [gh:cs50/python-cs50]  | [![i-stars]][stars]
 722  | [![i-forks]][forks]
 277  | [![i-watchers]][watchers]
 57
	| Downloads:  | [![i-pepy]][pepy]
 796k  | [![i-pypi]][pypistats]
 6.2k/month  | [![i-gh]][sharex]
 54

### Additional Context

- The existing [nixpkgs:libcs50] is the "CS50 library for C".
- It was added in [#234804][gh:nixos/nixpkgs#?q].
- Search link: [search.nixos:cs50].

CS50 is Harvard University's series of MOOC courses related to field of Computer Science.  And these libraries are helper libraries to ease some tasks for students in their educational endeavour.

### I assert that this issue is relevant for Nixpkgs

[open pull request]: https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22
[Nixpkgs Unstable]: https://search.nixos.org/packages?channel=unstable
[duplicate of any known issue]: https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc+is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22
[NixOS Code of Conduct]: https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md

* [x]  I assert that this package does not yet exist in an [open pull request] or in [Nixpkgs Unstable].
* [x]  I assert that this is not a [duplicate of any known issue].
* [x]  I assert that I have read the [NixOS Code of Conduct] and agree to abide by it.

### For this package's maintainers:

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/

[issues you find important]: ../issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

Add a 👍 [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410233
