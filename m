From: "willbou1" <willbou1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/mautrix-discord: init
Date: Sun, 10 Nov 2024 17:53:57 +0000
Message-ID: <355025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mautrix-discord is a Matrix <-> Discord bridge based on Mautrix. It has massive advantages over matrix-appservice-discord as it can bridge DMs as well as regular discord servers. The package was already in nixpkgs, but a service module with secret management and sensible defaults was missing. Here is the said module in this PR based on the one for mautrix-meta.

## Things done

- [x] Tested, as applicable
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355025
base-commit: 962a6862f07b2d719b0a6b3e1b264c6d8eb99c38
