From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace opencflite with CoreFoundation from Swift
Date: Wed, 01 May 2024 18:46:12 +0000
Message-ID: <308342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308342
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: CoreFoundation
- Latest released version: 6.0

The open-source CoreFoundation is available here, the opencflite repository hasn't been updated since 2015: https://github.com/apple/swift-corelibs-foundation/tree/release/6.0/CoreFoundation

This is already packaged as darwin.swift-corelibs-foundation but the package hard depends on launchd right now so doesn't compile on Linux as-is.

- Current version on the unstable channel: 476.19.0
- Current version on the stable/release channel: 476.19.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Related: #110357

**Notify maintainers**

@reckenrode I suppose, nobody really updated either of these ever since they were added and I think you're doing related toolchain stuff

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308342
