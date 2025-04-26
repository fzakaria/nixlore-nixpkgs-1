From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] stats: 2.11.36 -> 2.11.41
Date: Sat, 26 Apr 2025 19:05:14 +0000
Message-ID: <402105.patch.25f0e7cae1e3@nixpkgs.nixlore.dev>
In-Reply-To: <402105@nixpkgs.nixlore.dev>
References: <402105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402105/commits/25f0e7cae1e3ba483a1326ecd6931f0aa8d7e038
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exelban/stats/releases/tag/v2.11.41
Diff: https://github.com/exelban/stats/compare/v2.11.36...v2.11.41
(cherry picked from commit 0b86cb90e36c821a2d12ed176e41cdd107cbdfdf)
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index a1525f25c8c0..e4edb91ac049 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.11.36";
+  version = "2.11.41";
 
   src = fetchurl {
     url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
-    hash = "sha256-ESCZWWJwzkuc+51qSOVj635nADfz2lHRsfn6YQyB69U=";
+    hash = "sha256-iW22uCyfx9sCX3GyVmYzyJIHylxIpgJLns2oHVFBwc4=";
   };
 
   sourceRoot = ".";
