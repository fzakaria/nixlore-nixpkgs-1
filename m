From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] upgrading.chapter.md - Added NixOS-Nix version table
Date: Fri, 26 Jul 2024 23:39:44 +0000
Message-ID: <330293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330293
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
The [NixOS manual - upgrading section](https://nixos.org/manual/nixos/stable/index.html#sec-upgrading) warns the following
> It is generally safe to switch back and forth between channels. The only exception is that a newer NixOS may also have a newer Nix version, which may involve an upgrade of Nix’s database schema. This cannot be undone easily, so in that case you will not be able to go back to your original channel.

But it does not expand on what versions those are. The following table has been generated from the `release-{version}/pkgs/tools/package-management/nix/default.nix` nixStable/stable variable. If someone has more or better insight in how to derive the results, please do let me know!

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330293
base-commit: d1ebe90a314674833f2454ec2a6108b507344512
