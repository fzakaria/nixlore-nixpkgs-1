From: "PaulDance" <PaulDance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_slint-lsp_1.5.1_=E2=86=92_1.8.0?=
Date: Tue, 22 Oct 2024 11:11:30 +0000
Message-ID: <350459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350459
X-GitHub-Login: PaulDance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `slint-lsp`
- Latest released version: 1.8.0

- Current version on the unstable channel: 1.5.1
- Current version on the stable/release channel: 1.5.1

- [x] Checked the [nixpkgs pull requests for `slint-lsp`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+slint-lsp+is%3Aopen)

The build maintenance seems to have fallen out of date with the upstream version. Indeed, from the [latest build logs](https://nixpkgs-update-logs.nix-community.org/slint-lsp/2024-10-14.log), it seems the package is attempted to be built with testing code while dev-dependencies are not included somehow. It might be related to a change in features or other compilation options.

It seems [their build process](https://github.com/slint-ui/slint/blob/master/.github/workflows/slint_tool_binary.yaml) is not as simple as `cargo build`, so should be worth comparing to the current Nix side. Also, as the upstream project provides [official builds](https://github.com/slint-ui/slint/releases) for all supported platforms, it might be easier to simply download and extract the adequate `slint-lsp-*` archive rather than recompiling the whole program.

**Notify maintainers**

@xgroleau

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350459
