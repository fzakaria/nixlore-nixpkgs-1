From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbench: remove electron version pin
Date: Wed, 12 Jun 2024 09:27:47 +0000
Message-ID: <319287.patch.44d3de2f17a4@nixpkgs.nixlore.dev>
In-Reply-To: <319287@nixpkgs.nixlore.dev>
References: <319287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319287/commits/44d3de2f17a4d06af91c96c8fd67b4acaaeaadb1
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockbench/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 9cf8cac46c72..5f5f7da0f31d 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -7,11 +7,10 @@
   imagemagick,
   copyDesktopItems,
   makeDesktopItem,
-  electron_28,
+  electron
 }:
 
 let
-  electron = electron_28;
   electronDist = "${electron}/${if stdenv.isDarwin then "Applications" else "libexec/electron"}";
 in
 buildNpmPackage rec {
