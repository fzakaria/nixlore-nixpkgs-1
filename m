From: "mavericm1" <mavericm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardcoded /bin/bash in gnomeExtensions.custom-command-list
Date: Tue, 03 Dec 2024 23:50:09 +0000
Message-ID: <361603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361603
X-GitHub-Login: mavericm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

gnomeExtensions.custom-command-list

Has a hardcoded /bin/bash path which fails to run on nixos

https://github.com/StorageB/custom-command-menu/blob/85791bc212be4a598b79a720744ce93d63760ad0/extension.js#L91

## Steps To Reproduce

Steps to reproduce the behavior:

1. install gnomeExtensions.custom-command-list
2. enable the extension and add any command
3. look at journalctl

## Expected behavior

should not be using a hardcoded path to bash

## Screenshots

n/a

## Additional context

n/a

## Metadata

will add when i can 

## Notify maintainers

@honnip 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361603
