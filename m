From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: `libmultiprocess`
Date: Thu, 28 Nov 2024 17:27:18 +0000
Message-ID: <359902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359902
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

[`libmultiprocess`](https://github.com/chaincodelabs/libmultiprocess) is a C++ library and code generator making it easy to call functions and reference objects in different processes.

Bitcoin Core is starting to use this lib as dependency for IPC. It would be nice to have `libmultiprocess` available for derivation builds via `pkg-config` + `cmake`.

## Notify maintainers

@prusnak @roconnor

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359902
