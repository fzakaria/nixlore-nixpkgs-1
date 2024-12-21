From: "AyushmaanAggarwal" <AyushmaanAggarwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre is no longer able to detect kindle without the udisk2 service
Date: Sat, 21 Dec 2024 08:27:49 +0000
Message-ID: <367041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367041
X-GitHub-Login: AyushmaanAggarwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The calibre package isn't able to mount a kindle drive without the `service.udisk2.enable = true;`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch calibre (7.22 in unstable branch)
2. Plug in kindle device
3. Get error messages org.freedesktop.UDisk2 doens't have a .service file and is unable to mount a kindle device 
4. Kindle doesn't show up in calibre

## Expected behavior

Mount kindle device if a kindle is plugged in while calibre is running

## Solution

Add udisk2 service as a dependency/optional dependency of calibre

## Notify maintainers

@pSub 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367041
