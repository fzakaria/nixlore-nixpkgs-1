From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/snapper: Don't create broken snapper-boot.service
Date: Tue, 18 Jun 2024 02:42:46 +0000
Message-ID: <320673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320673
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

If `services.snapper.snapshotRootOnBoot` is disabled (the default), the NixOS snapper module still creates an empty and invalid systemd service for snapper-boot. This PR fixes it.

cc: @markuskowa @Artturin

## Things done

- [x] Added a check in the snapper nixos test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320673
base-commit: fdf1bf66c5f7825ebd59f71c06b7788312b69e4e
