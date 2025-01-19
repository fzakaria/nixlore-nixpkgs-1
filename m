From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] alt-tab-macos: 7.18.0 -> 7.18.1
Date: Sun, 19 Jan 2025 16:10:37 +0000
Message-ID: <375098.patch.1c78a076b422@nixpkgs.nixlore.dev>
In-Reply-To: <375098@nixpkgs.nixlore.dev>
References: <375098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375098/commits/1c78a076b422cfa7d6eb0c272857ead1e1c7bb49
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lwouis/alt-tab-macos/releases/tag/v7.18.1
Diff: https://github.com/lwouis/alt-tab-macos/compare/v7.18.0...v7.18.1
(cherry picked from commit df37cbe308f425534efa4d92483fdb2077b105eb)
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 640fd55fa146..f4e59d2af129 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alt-tab-macos";
-  version = "7.18.0";
+  version = "7.18.1";
 
   src = fetchurl {
     url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${finalAttrs.version}/AltTab-${finalAttrs.version}.zip";
-    hash = "sha256-9+XK+rDyV2V4RIAfMR2EUcSf6AEpQKAOLDp6RXb5Wb8=";
+    hash = "sha256-PMnA0G/CuofKR7mlWkcbQ+JVdGf91yQf7q8znFCIujY=";
   };
 
   sourceRoot = ".";
