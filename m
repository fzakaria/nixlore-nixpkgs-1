From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glitchtip: 5.0.5 -> 5.0.9
Date: Tue, 15 Jul 2025 17:43:38 +0000
Message-ID: <425514.patch.ad5e9b26e403@nixpkgs.nixlore.dev>
In-Reply-To: <425514@nixpkgs.nixlore.dev>
References: <425514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425514/commits/ad5e9b26e403cabba9f98b293ee0ffef10bef0f9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v5.0.9/CHANGELOG
Diff: https://gitlab.com/glitchtip/glitchtip-backend/-/compare/v5.0.5...v5.0.9
---
 pkgs/by-name/gl/glitchtip/frontend.nix        |   10 +-
 pkgs/by-name/gl/glitchtip/package.nix         |   17 +-
 .../by-name/gl/glitchtip/update_esbuild.patch | 6764 +++++++++++++++++
 3 files changed, 6775 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/gl/glitchtip/update_esbuild.patch

[nixlore: this patch is 274950 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
diff --git a/pkgs/by-name/gl/glitchtip/update_esbuild.patch b/pkgs/by-name/gl/glitchtip/update_esbuild.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/ad5e9b26e403cabba9f98b293ee0ffef10bef0f9.patch
