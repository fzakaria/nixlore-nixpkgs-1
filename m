From: "sehe" <sgheeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roon-server: 2.50.1528 -> 2.51.1534
Date: Fri, 16 May 2025 00:53:36 +0000
Message-ID: <407492.patch.876154820f89@nixpkgs.nixlore.dev>
In-Reply-To: <407492@nixpkgs.nixlore.dev>
References: <407492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407492/commits/876154820f89221ab3746568bf0394a0fdc27bfa
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-51-and-arc-1-66-are-live/299274
---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index 257de8ee053a..63b751a2a2e6 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.50.1528";
+  version = "2.51.1534";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-8Dxxjj/5JSuXeTxTV2l37ZAmf6BDdhykPSinmgZeEVY=";
+    hash = "sha256-x9zbWJ4lrqfC1CPquGsdgzhO3WBzd46dlZy6APqJbcg=";
   };
 
   dontConfigure = true;
