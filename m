From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki-init.service from mediawiki module always fails
Date: Tue, 07 Jan 2025 01:14:37 +0000
Message-ID: <371631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371631
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

An out of date lockfile in the mediawiki package makes the mediawiki-init.service fails every time:
```
Error: your composer.lock file is not up to date. Run "composer update --no-dev" to install newer dependencies
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. enable mediawiki module in your nixos config
2. nixos-rebuild switch

## Expected behavior

the service does not fail to start.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@astro
@SuperSandro2000
@tanneberger
@gshipunov
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371631
