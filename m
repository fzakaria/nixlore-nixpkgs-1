From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: ocamlPackages.bap 2.5.0 -> unstable?
Date: Tue, 19 Mar 2024 06:41:26 +0000
Message-ID: <297117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297117
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although 2.5.0 is the latest officially-marked release, the upstream project has seen notable development in the past 2 years. Some of the most important are a migration to Dune (away from a bespoke Makefile-based system), and compatibility with recent LLVM versions (15, 16, 17). The pace of development has slowed recently, so it is not clear when a new release would be made.

Upgrading should make building and packaging much simpler, and (optimistically) it might fix dynamic linking errors arising from their current custom plugin system.

Is there interest in such an upgrade? Maybe both stable and unstable BAP versions can be maintained..? I can also help with this.

https://github.com/BinaryAnalysisPlatform/bap

https://github.com/BinaryAnalysisPlatform/bap/compare/v2.5.0...master

- Package name: ocamlPackages.bap
- Latest released version: 2.5.0

- Current version on the unstable channel: 2.5.0
- Current version on the stable/release channel: 2.5.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@maurer

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297117
