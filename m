From: "fearlessgeekmedia" <fearlessgeekmedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: BaCon (not the one currently there)
Date: Mon, 19 Feb 2024 00:12:16 +0000
Message-ID: <289872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289872
X-GitHub-Login: fearlessgeekmedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[BaCon](http://www.basic-converter.org/) is a free [BASIC](http://en.wikipedia.org/wiki/BASIC_programming_language) to C translator for Unix-based systems, which runs on most Unix/Linux/BSD platforms, including MacOSX. It intends to be a programming aid in creating tools which can be compiled on different platforms (32bit and 64bit), while trying to revive the days of the good old BASIC.

BaCon can be described as a translator, a converter, a source-to-source compiler, a transcompiler or a transpiler. It also can be described as a very elaborate preprocessor to C. BaCon is implemented in generic shell script and in itself. Therefore, to start using Bacon, the target system must have either [Korn Shell](http://www.kornshell.com/), or [ZShell](http://www.zsh.org/), or [Bourne Again Shell (BASH)](http://www.gnu.org/software/bash) available.
The shell script implementation can convert and compile the BaCon version of BaCon. This will deliver the binary version of BaCon which has an extremely high conversion performance. On newer systems, the average conversion rate usually lies above 10.000 lines per second.

Code converted by BaCon can be compiled by [GCC](http://gcc.gnu.org/), the [Compaq C Compiler](https://h20195.www2.hpe.com/v2/gethtml.aspx?docname=c04168428), [TCC](http://bellard.org/tcc/), the [clang/LLVM compiler](http://clang.llvm.org/) (and possibly by other C compilers), but also by C++ compilers like [g++](http://gcc.gnu.org/) or [clang++](http://clang.llvm.org/).


**Metadata**

* homepage URL: https://www.basic-converter.org/
* source URL: https://www.basic-converter.org/stable/bacon-4.7.2.tar.gz
* license: MIT
* platforms: Linux, MacOS, OpenBSD

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289872
