From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt6Packages.qtwebengine on aarch64-linux
Date: Wed, 25 Dec 2024 10:09:20 +0000
Message-ID: <368087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368087
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt6Packages.qtwebengine now fails to build on aarch64-linux, nixpkgs master.
See e.g. https://hydra.nixos.org/build/282739757

## Additional context

- x86_64-linux seems OK
- it probably started with upgrading the default compiler from gcc13 to gcc14
- it blocks the `nixos-unstable` channel, e.g. through the plasma6 ISO

## Notify maintainers

@NickCao

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368087
