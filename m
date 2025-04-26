From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] stats: 2.11.30 -> 2.11.31
Date: Sat, 26 Apr 2025 19:05:10 +0000
Message-ID: <402105.patch.267d13ca90d1@nixpkgs.nixlore.dev>
In-Reply-To: <402105@nixpkgs.nixlore.dev>
References: <402105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402105/commits/267d13ca90d1985ed6b1ae2f222ae7d7c8ccd974
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exelban/stats/releases/tag/v2.11.31
Diff: https://github.com/exelban/stats/compare/v2.11.30...v2.11.31
(cherry picked from commit 2dce35e369d49949dfec3223456429696a3b7fcf)
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index ada8ab1d47b0..e95535ae30cb 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.11.30";
+  version = "2.11.31";
 
   src = fetchurl {
     url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
-    hash = "sha256-WkNiZZq2PfGp65d82YHupiczojSktDAe4p4WiUj5xWM=";
+    hash = "sha256-E+JSN1FKWLt4r2lNjLNNMKnVD+SV8XueRyi8Xj5VUWo=";
   };
 
   sourceRoot = ".";
