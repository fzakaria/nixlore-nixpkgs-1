From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmpfiles.d permissions not applied on activation
Date: Mon, 16 Dec 2024 12:10:26 +0000
Message-ID: <365584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365584
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have several rules for giving nginx permissions to certain directories, and when I make a change these seem to go missing.

## Steps To Reproduce

Steps to reproduce the behavior:

1. make a change in the config
2. deploy with rs-deploy which runs the activation script

## Expected behavior

nginx should still have access to what it had access before

## Additional context

I upgraded from 23.11 which was fine and now on 24.11 it's problematic

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/run/current-system/nixpkgs`

## Notify maintainers

@nikstur

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365584
