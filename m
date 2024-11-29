From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.networking.scripted.dhcpSimple is very flaky
Date: Fri, 29 Nov 2024 09:36:55 +0000
Message-ID: <360089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test now commonly needs many attempts to succeed, which is very annoying as it's a channel blocker.  Many *manual* retries are needed for any advancing of `nixos-unstable` or `nixos-24.11` channels.

Examples:
  - https://hydra.nixos.org/build/280079474#tabs-buildsteps
  - https://hydra.nixos.org/build/280158542#tabs-buildsteps


This test has no `.meta.maintainers`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360089
