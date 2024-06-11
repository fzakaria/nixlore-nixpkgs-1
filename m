From: "thom-cameron" <thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: CONTRIBUTING.md links to GitHub CLI instead of git instructions
Date: Tue, 11 Jun 2024 09:45:36 +0000
Message-ID: <319031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319031
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

In the "How to create pull requests" section of CONTRIBUTING.md, the "[Configure the upstream Nixpkgs repository](https://docs.github.com/en/get-started/quickstart/fork-a-repo#configuring-git-to-sync-your-fork-with-the-upstream-repository)" step links to instructions for GitHub CLI rather than git - the CLI for which the rest of the instructions were written.

This probably isn't a problem for most people but I'm unfamiliar with contributing to other peoples' git repos and didn't know what to do when I couldn't get this working. I ended up using the GitHub website GUI instead of following the rest of the CONTRIBUTING.md instructions and causing some crazy problem as a result. Apologies to anyone reading this who was randomly spammed by me.

## Proposal

Link to or explain how to configure git to use NixOS/nixpkgs as the upstream repository rather than using GitHub CLI in CONTRIBUTING.md.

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

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319031
