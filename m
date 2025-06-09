From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] texinfo6_5: drop
Date: Mon, 09 Jun 2025 01:17:56 +0000
Message-ID: <415152.patch.26b4a9ea81db@nixpkgs.nixlore.dev>
In-Reply-To: <415152@nixpkgs.nixlore.dev>
References: <415152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415152/commits/26b4a9ea81dbfa71ee1758e467481f1633d97563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texinfo/packages.nix | 4 ----
 pkgs/top-level/all-packages.nix                  | 1 -
 2 files changed, 5 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/packages.nix b/pkgs/development/tools/misc/texinfo/packages.nix
index 6a6255ae6eb9..b385c25fe3d2 100644
--- a/pkgs/development/tools/misc/texinfo/packages.nix
+++ b/pkgs/development/tools/misc/texinfo/packages.nix
@@ -65,10 +65,6 @@ let
   };
 in
 {
-  texinfo6_5 = buildTexinfo {
-    version = "6.5";
-    hash = "sha256-d3dLP0oGwgcFzC7xyASGRCLjz5UjXpZbHwCkbffaX2I=";
-  };
   texinfo6 = buildTexinfo {
     version = "6.8";
     hash = "sha256-jrdT7Si8oh+PVsGhgDYq7XiSKb1i//WL+DaOm+tZ/sQ=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e2a10cb18da..8d5d3045e402 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7687,7 +7687,6 @@ with pkgs;
 
   texinfoPackages = callPackages ../development/tools/misc/texinfo/packages.nix { };
   inherit (texinfoPackages)
-    texinfo6_5
     texinfo6
     texinfo7
     ;
