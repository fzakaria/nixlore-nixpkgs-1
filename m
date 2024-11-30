From: =?utf-8?q?Lo=C3=AFs?= <49660929+SailorSnoW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.0-1470 -> 2.0-1483
Date: Sat, 30 Nov 2024 12:24:19 +0000
Message-ID: <360395.patch.528f3ea62a48@nixpkgs.nixlore.dev>
In-Reply-To: <360395@nixpkgs.nixlore.dev>
References: <360395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360395/commits/528f3ea62a48c4495b0e90405f2d60386bdf5518
X-GitHub-Login: SailorSnoW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index de90d8b8e040..dd79f2b66da5 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -15,7 +15,7 @@
 , stdenv
 }:
 let
-  version = "2.0-1470";
+  version = "2.0-1483";
   urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ] version;
 in
 stdenv.mkDerivation {
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-esaxrSdvl1qUNfotOSs8Tj/AUg6hFpl23DGbji/uFO8=";
+    hash = "sha256-y8MYiWlc3HfF7a3n7yrs84H/9KbEoANd8+7t2ORIm6w=";
   };
 
   dontConfigure = true;
