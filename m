From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] turbo: 1.13.2 -> 2.0.12
Date: Thu, 18 Jul 2024 23:56:43 +0000
Message-ID: <328295.patch.a6155fc2c326@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/a6155fc2c32682b411306b2fb1142129e6e9bec5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vercel/turbo/releases/tag/v2.0.12
Diff: https://github.com/vercel/turbo/compare/v1.13.2...v2.0.12
---
 pkgs/by-name/tu/turbo-unwrapped/Cargo.lock    | 13638 ----------------
 .../tu/turbo-unwrapped/enable-lazy_cell.patch |    12 +
 pkgs/by-name/tu/turbo-unwrapped/package.nix   |    37 +-
 3 files changed, 33 insertions(+), 13654 deletions(-)
 delete mode 100644 pkgs/by-name/tu/turbo-unwrapped/Cargo.lock
 create mode 100644 pkgs/by-name/tu/turbo-unwrapped/enable-lazy_cell.patch

[nixlore: this patch is 334709 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/tu/turbo-unwrapped/Cargo.lock b/pkgs/by-name/tu/turbo-unwrapped/Cargo.lock
diff --git a/pkgs/by-name/tu/turbo-unwrapped/enable-lazy_cell.patch b/pkgs/by-name/tu/turbo-unwrapped/enable-lazy_cell.patch
diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a6155fc2c32682b411306b2fb1142129e6e9bec5.patch
