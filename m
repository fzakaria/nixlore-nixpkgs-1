From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libxml2
Date: Wed, 06 Dec 2023 00:17:26 +0000
Message-ID: <272383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272383
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang` segfaults when trying to build `libxml2` with `icuSupport=true` on x86_64-darwin

### Build log
https://logs.ofborg.org/?key=nixos/nixpkgs.267311&attempt_id=232993d1-2622-403f-ac62-35616dcebc56

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272383
