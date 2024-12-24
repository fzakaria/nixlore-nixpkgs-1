From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: picolibc
Date: Tue, 24 Dec 2024 23:16:32 +0000
Message-ID: <368022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368022
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

"a C library designed for embedded 32- and 64- bit systems."
This libc implementation might also have less issues with an LLVM toolchain compared to newlib. 

https://github.com/NixOS/nixpkgs/issues/307600 is a prerequisite - you can't pass a specific derivation to use when cross compiling with crossSystem so picolibc can't be used until that is figured out

## Metadata

* homepage URL: https://keithp.com/picolibc/
* source URL: https://github.com/picolibc/picolibc
* license: BSD-2-clause + BSD-3-clause
* platforms: all (it's a baremetal libc meant to be compiled for embedded systems)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368022
