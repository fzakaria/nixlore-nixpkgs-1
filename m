From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bodyclose: 0-unstable-2024-01-26 -> 0-unstable-2024-10-17
Date: Sun, 17 Nov 2024 21:01:01 +0000
Message-ID: <356808.patch.7c93b1ad10ca@nixpkgs.nixlore.dev>
In-Reply-To: <356808@nixpkgs.nixlore.dev>
References: <356808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356808/commits/7c93b1ad10ca6694756c0542655bc4ae19545aa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bodyclose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bodyclose/package.nix b/pkgs/by-name/bo/bodyclose/package.nix
index 9072fe4c1045..2665fcafe745 100644
--- a/pkgs/by-name/bo/bodyclose/package.nix
+++ b/pkgs/by-name/bo/bodyclose/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule {
   pname = "bodyclose";
-  version = "0-unstable-2024-01-26";
+  version = "0-unstable-2024-10-17";
 
   src = fetchFromGitHub {
     owner = "timakin";
     repo = "bodyclose";
-    rev = "f835fa56326ac81b2d54408f1a3a6c43bca4d5aa";
-    hash = "sha256-yPvBDJx6ECrSLDazdNDRl79iogsZO2qNWHuUuwQoRHU=";
+    rev = "adbc21e6bf369ca6d936dbb140733f34867639bd";
+    hash = "sha256-GNZNzXEZnIxep5BS1sBZsMl876FwwIkOBwHAMk/73fo=";
   };
 
   vendorHash = "sha256-8grdJuV8aSETsJr2VazC/3ctfnGh3UgjOWD4/xf3uC8=";
