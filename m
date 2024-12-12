From: "JakobSuppan" <JakobSuppan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Davinci-Resolve-Studio: Add udev rule for hardware dongle
Date: Thu, 12 Dec 2024 16:14:18 +0000
Message-ID: <364646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364646
X-GitHub-Login: JakobSuppan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When starting the program without root privileges it produces a segfault when trying to access the hardware dongle. There is a rule for the `vendorId=="ledb"`, but not for `vendorId=="096e"`

## Steps To Reproduce

Steps to reproduce the behavior:

Start resolve-studio with normal privileges with the affected hardware dongle attached. 

## Expected behavior

Resolve starting normally and skipping the prompt for license input.


## Additional context


## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`



## Notify maintainers

@orivej 
@amarshall 
@jshcmpbll 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364646
