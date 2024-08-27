From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbench: remove electron version pin
Date: Tue, 27 Aug 2024 20:16:29 +0000
Message-ID: <337787.patch.b2a845d7eeb1@nixpkgs.nixlore.dev>
In-Reply-To: <337787@nixpkgs.nixlore.dev>
References: <337787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337787/commits/b2a845d7eeb122aeb75e1dc6e28b17b1bc7ab7b0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44d3de2f17a4d06af91c96c8fd67b4acaaeaadb1)
---
 pkgs/by-name/bl/blockbench/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index cc066a67a9ed..dd67ae2d1841 100644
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
