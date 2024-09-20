From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_swift_5.8_=E2=86=92_6?=
Date: Fri, 20 Sep 2024 08:36:10 +0000
Message-ID: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: swift
- Latest released version: 6
- [x ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@dtzWill @trepetti @dduan @Trundle @stephank 

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

https://www.swift.org/install/linux/debian/12/#versions
Swift also supports a static SDK now, it would be truly great to also have support for that.
After trying to update the package myself, I wonder if package updates were not simpler if we would just use the official swift build process instead of hacking together our own. The current version is hopelessly behind the official, with the release of cross-compiling targets such as the static SDK and WASM, which are both highly relevant, it would seem prudent to re-evaluate if `utils/update-checkout` and `utils/build-script` would not simplfy the process to a great extent.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343210
