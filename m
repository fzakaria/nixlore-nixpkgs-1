From: "MichaelOultram-pexip" <MichaelOultram-pexip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_cargo-insta_1.33.0_=E2=86=92_1.39.0?=
Date: Wed, 05 Jun 2024 09:59:15 +0000
Message-ID: <317404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317404
X-GitHub-Login: MichaelOultram-pexip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: cargo-insta
- Latest released version: 1.39.0

- Current version on the unstable channel: 1.33.0
- Current version on the stable/release channel: 1.33.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Suspected issue**
It appears that this package should have been updated automatically by https://github.com/nix-community/nixpkgs-update, but this has been failing since 1.33.0 as the Cargo.lock file has been removed from the repo.

https://nixpkgs-update-logs.nix-community.org/cargo-insta/2024-06-05.log
https://github.com/mitsuhiko/insta/pull/410

**Notify maintainers**

@figsoda @oxalica @matthiasbeyer

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317404
