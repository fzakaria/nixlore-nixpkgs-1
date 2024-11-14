From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clamav not able to scan
Date: Thu, 14 Nov 2024 20:55:53 +0000
Message-ID: <355999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355999
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

clamscan does not work since clamav folder in share is missing!?

In 24.05 nixos

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p clamav
2. clamscan -i
4. `LibClamAV Error: cl_load(): No such file or directory: /nix/store/agiw2n1rhzxfhmykyf5m2b83jl8nknl2-clamav-1.3.1/share/clamav
ERROR: Can't get file status`

## Expected behavior

clamscan works

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@robberer
@LeSuisse
@Lurkki14

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355999
