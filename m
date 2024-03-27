From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] Add network library
Date: Wed, 27 Mar 2024 04:32:57 +0000
Message-ID: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

See https://github.com/NixOS/nixpkgs/pull/258250 for discussion about why this would be beneficial to nixpkgs.

This PR was created at the request of @infinisil to be smaller and include a design document.
The design document is fairly terse. Any comments or feedback are welcome to help improve it.

Considerations for this PR and differences from the previous PR.

- Going forward, the number of functions exposed will be significantly less. Rather than exporting many functions, a few functions (currently one) that create `IPv4Address` attrsets will be exposed.
- The attrset will have (lazy) attributes that accomplish the same functions as in the previous PR.
- There are now tests and a design document similar to the fileset and path libraries.
- Currently only IPv4 is implement to keep the PR small. IPv6 will be implemented in the future.
- The number of attributes in the `IPv4Address` attrset is limited to keep the PR small. More attributes will be implemented in the future.

## Things done

- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299409
base-commit: 1b4adc17732fdbf398b709284cf165599b7c6737
