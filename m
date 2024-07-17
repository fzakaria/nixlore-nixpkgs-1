From: "IbrahimOuhamou" <ouhamouy10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] removed popping-dikr package definition in all-packages.nix
Date: Wed, 17 Jul 2024 12:34:03 +0000
Message-ID: <327904.patch.7d22beab556a@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904/commits/7d22beab556afb1ca6ef4b17511798523b412ebf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index beb0672791c5..bca72068589a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30884,8 +30884,6 @@ with pkgs;
   gum = callPackage ../applications/misc/gum { };
   pop = callPackage ../applications/misc/pop { };
 
-  popping-dikr = callPackage ../by-name/po/popping-dikr/package.nix { };
-
   hydrus = python3Packages.callPackage ../applications/graphics/hydrus {
     inherit miniupnpc swftools;
     inherit (qt6) wrapQtAppsHook qtbase qtcharts;
