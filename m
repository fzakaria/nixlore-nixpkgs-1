From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongosh can not be updated automatically
Date: Thu, 02 Jan 2025 03:16:14 +0000
Message-ID: <370110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370110
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

mongosh can be updated by running `nix-shell maintainers/scripts/update.nix --argstr package mongosh`. However, it can't be updated automatically. See https://nixpkgs-update-logs.nix-community.org/mongosh/2024-10-01.log.
```
No auto update branch exists
Old version 2.3.0" not present in master derivation file with contents: { lib
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. ...
2. ...
3. ...

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370110
