From: "greaka" <greaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: oven-media-engine
Date: Sun, 29 Dec 2024 02:14:45 +0000
Message-ID: <368978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368978
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *oven-media-engine*

## Build log

https://hydra.nixos.org/build/282843430

## Additional context

https://github.com/NixOS/nixpkgs/pull/346552 broke the oven-media-engine build. the nix package includes a patch that does not work on 7.1.

This is probably also broken on 24.11.

## Metadata

## Notify maintainers

Hey @emilazy, you introduced the patch and also broke it. What's your plan to get this unstuck? Should the patch be reverted and then ffmpeg 5 be used? Or the arch route of 4.4?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368978
