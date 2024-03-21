From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: missing platform support tiers (RFC 0046)
Date: Thu, 21 Mar 2024 17:35:35 +0000
Message-ID: <297777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297777
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The [0046-platform-support-tiers](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) RFC has been there for 3 years, but we still don't have a proper documentation of how things going on, except a rough list in that 3-year-ago RFC.

There's [one file](https://github.com/NixOS/nixpkgs/blob/b19e9bebdc8ee7dce5a4c40e510165f0011008b7/doc/using/platform-support.chapter.md) only listing the widely-known `{x86_64,aarch64}-{linux,darwin}` though.

## Proposal

Update the docs, and have some people responsible for regularly checking and evaluating the situation (another meeting & report topic?), and managing the docs (hope there are also some people willing to share their ongoing attempts in that place, such as [NixBSD](https://github.com/nixos-bsd/nixbsd) or many RISC-V people are doing)

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

I'll @ some people who have done related work before. Sorry if this bothers you.

@asymmetric @graham-at-target @Ericson2314 @7c6f434c @zimbatm @matthewbauer

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297777
