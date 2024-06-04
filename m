From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] csound-plugins: init at 1.0.2
Date: Tue, 04 Jun 2024 09:44:54 +0000
Message-ID: <317155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Some features which were previously built in to Csound have been moved to an [external plugins repository](https://github.com/csound/plugins).

Examples of removed functionality includes the Jacko opcodes, FLTK, and the virtual MIDI keyboard.

This patch allows the lost opcodes to be used again.

## Things done

- [x] Built on platform(s): `x86_64-linux`, `x86_64-linux.pkgsCross.aarch64-multiplatform`, `x86_64-linux.pkgsCross.raspberryPi`
- [x] Tested: has a package test to check for plugin opcodes
- [x] Tested basic functionality of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317155
base-commit: 7bf4340e732186360c5e98b3de657d7c04e57bab
