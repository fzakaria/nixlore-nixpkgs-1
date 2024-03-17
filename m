From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_lightningcss_1.24.0_=E2=86=92_1.24.1?=
Date: Sun, 17 Mar 2024 12:50:50 +0000
Message-ID: <296639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296639
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: lightningcss
- Latest released version: 1.24.1

- Current version on the unstable channel: 1.22.0
- Current version on the stable/release channel: 1.24.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

myself, @toastal

-----

Note for maintainers: Despite being a minor version bump, an entire dependency chain was added for NAPI which I think has something to do with WASM which fails the `cargo-auditable` test in Nix. See lightningcss’s open bug on their Microsoft GitHub proprietary issue tracker @ https://github.com/parcel-bundler/lightningcss/issues/702 As a non-Rust developer, I have no idea what this error is supposed to mean with its Cargo package management. Hopefully their maintainer will eventually have a look.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project.
I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296639
