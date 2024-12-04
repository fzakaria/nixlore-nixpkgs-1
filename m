From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch on Mixxx
Date: Wed, 04 Dec 2024 08:54:42 +0000
Message-ID: <361702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361702
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. add mixxx from unstable to your system flake

## Expected behavior

Mixxx is built without issues

## Screenshots
```
error: hash mismatch in fixed-output derivation '/nix/store/5s1fzkr0wlcdl91n2bl8vmjsxnxk0q1p-source.drv':
         specified: sha256-foY4K1rSth0GUjM1xpctI3fpavVjGoPMnRN2tT4Lsqg=
            got:    sha256-YfpFRLosIIND+HnZN+76ZY0dQqEJaFkWZS84gZOCdfc=
error: 1 dependencies of derivation '/nix/store/gq7d6ppnh9vkqziqly7b6x9klmjp24zb-mixxx-2.4.2.drv' failed to build
```
(I can't seem to find any build logs, so I cannot provide them here)

## Additional context

## Metadata

## Notify maintainers

@benley
@bfortz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361702
