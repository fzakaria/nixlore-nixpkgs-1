From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashspace: 2.3.29 -> 3.3.39
Date: Mon, 14 Apr 2025 17:41:48 +0000
Message-ID: <398629.patch.8758e3fe227e@nixpkgs.nixlore.dev>
In-Reply-To: <398629@nixpkgs.nixlore.dev>
References: <398629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398629/commits/8758e3fe227eedea2d0b012a955df813dfbb57dd
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashspace/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flashspace/package.nix b/pkgs/by-name/fl/flashspace/package.nix
index 518eeeb1d39a..66418c005820 100644
--- a/pkgs/by-name/fl/flashspace/package.nix
+++ b/pkgs/by-name/fl/flashspace/package.nix
@@ -1,13 +1,12 @@
 {
   fetchzip,
-  gitUpdater,
   lib,
   stdenv,
   nix-update-script,
 }:
 
 let
-  version = "2.3.29";
+  version = "3.3.39";
 in
 stdenv.mkDerivation {
   pname = "flashspace";
@@ -16,7 +15,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/wojciech-kulik/FlashSpace/releases/download/v${version}/FlashSpace.app.zip";
-    hash = "sha256-aBqlxIPPhx5GwNowf172Ko10g8RXnN7nIJaD3Zh4TPg=";
+    hash = "sha256-/mgdeRxaxq+oIjbbaxCSExHxyYqqWl80+6jPzPIhT4M=";
   };
 
   installPhase = ''
