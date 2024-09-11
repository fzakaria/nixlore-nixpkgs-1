From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_lightningcss_1.26.0_=E2=86=92_1.27.0?=
Date: Wed, 11 Sep 2024 06:47:51 +0000
Message-ID: <341154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341154
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: lightningcss
- Latest released version: 1.27.0

- Current version on the unstable channel: 1.26.0
- Current version on the stable/release channel: 🤷

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@toastal

-----

Note for maintainers: Please tag this issue in your PR.

Bumping the hash to `sha256-YOTFyIDQIdqnrbXtnnY5U32rk9/fZ+1NcSb3slgkxZU=` from `1.27.0` tag, failed to get to the `cargoHash` phase about vendored dependencies. I don’t really know Rust’s packaging system to understand what these errors mean. Log trying to build: https://paste.sr.ht/~toastal/1248ac6f417bb6181dbb8bc4987a35eca7b6bc24

Again, since the color mixing regression <https://github.com/parcel-bundler/lightningcss/issues/685> persists so I still can’t upgrade past 1.23.x personally so it is hard to be motivated to maintain versions I can’t use.

@JohnRTitor you helped out with the previous patch, perhaps you have some insight?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^no-ms-gh]

[^no-ms-gh]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341154
