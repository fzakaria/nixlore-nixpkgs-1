From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: clarify stdenv phase flag attributes
Date: Fri, 01 Dec 2023 04:30:07 +0000
Message-ID: <271360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271360
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I found it a bit confusing that a build target like `all` in `make all` was specified as part of the `buildFlags` but for e.g. `checkFlags` the target was specified separately. When a new user (like myself) is editing a derivation where only `buildFlags`, `checkFlags`, and `installFlags` are defined (for example) it is helpful if the documentation is clear about this distinction.

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271360
base-commit: 77651cc03509c9a6fc29329b5db77272f2e2cec2
