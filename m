From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] alt-tab-macos: 7.19.1 -> 7.20.0
Date: Fri, 28 Feb 2025 01:56:06 +0000
Message-ID: <385695.patch.b7bb4f7bb871@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/b7bb4f7bb8713855ba60df2767e6d7d975d3b39e
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lwouis/alt-tab-macos/releases/tag/v7.20.0
Diff: https://github.com/lwouis/alt-tab-macos/compare/v7.19.1...v7.20.0
(cherry picked from commit c6bafa204cc3b6ccc392957bcd55193c80df1da5)
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index e669f75d5244..3ea1aa088bb9 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alt-tab-macos";
-  version = "7.19.1";
+  version = "7.20.0";
 
   src = fetchurl {
     url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${finalAttrs.version}/AltTab-${finalAttrs.version}.zip";
-    hash = "sha256-eT/HZDBDtOh9uQEffLhlBXfWuPSM/bnpgp5OFnSuCBk=";
+    hash = "sha256-B1cRQWXjlvj0/4HNyymT8dKySFflNRhH4O9J37CyhqM=";
   };
 
   sourceRoot = ".";
