From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-info builds multiuser.drv and fails on a single user installation
Date: Tue, 03 Dec 2024 09:29:02 +0000
Message-ID: <361396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361396
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running `nix-info -m` times out on a nix-on-droid setup.

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix shell nixpkgs#nix-info
2. nix-info -m -d

## Expected behavior

Output for that platform

## Screenshots

## Additional context

The process hangs indefinitly trying to build /ni/store/...-diagnostics-multiuser.drv

https://github.com/nix-community/nix-on-droid/discussions/428

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361396
