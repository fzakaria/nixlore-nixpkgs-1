From: "guhou" <guhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_datafusion_33.0.0_=E2=86=92_41.0.0?=
Date: Mon, 02 Sep 2024 07:39:13 +0000
Message-ID: <338955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338955
X-GitHub-Login: guhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: datafusion-cli
- Latest released version: 41.0.0

- Current version on the unstable channel: 33.0.0
- Current version on the stable/release channel: 33.0.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Current version of `datafusion-cli` transitively depends on an old version of the `time` crate, which [breaks on Rust 1.80.0](https://github.com/NixOS/nixpkgs/issues/332957). Since the issue is well and truly fixed upstream, might as well bump the version.

**Notify maintainers**

- @happysalada

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338955
