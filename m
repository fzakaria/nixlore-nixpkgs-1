From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: doesn't include `nixdoc` for functions under `pkgs/`
Date: Mon, 30 Dec 2024 20:42:56 +0000
Message-ID: <369483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369483
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Functions defined under `pkgs/`, such as `pkgs.nixos`, do not have their inline `nixdoc` rendered in the nixpkgs manual.

## Steps To Reproduce

Search for `pkgs.nixos` (or equivalent) in the manual.

## Expected behavior

The documentation of `pkgs.nixos` is available.

## Notify maintainers

@NixOS/documentation-team 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369483
