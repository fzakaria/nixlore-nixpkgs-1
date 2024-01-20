From: "Tianjiao Huang" <git@tjhu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: 3.27.8 -> 3.28.1
Date: Sat, 20 Jan 2024 00:35:30 +0000
Message-ID: <282179.patch.db53b1f032c3@nixpkgs.nixlore.dev>
In-Reply-To: <282179@nixpkgs.nixlore.dev>
References: <282179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282179/commits/db53b1f032c3c2d8af86d69ae8b64225bc50ffcf
X-GitHub-Login: tjhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://cmake.org/cmake/help/v3.28/release/3.28.html
---
 pkgs/by-name/cm/cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 51db582b68f2..3dd93ddb43a6 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -46,11 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "3.27.8";
+  version = "3.28.1";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/s4kVj9peHD7uYLqi/F0gsnV+FXYyb8LgkY9dsno0Mw=";
+    hash = "sha256-FelPg+ZH99YgoUCnpdp2NJ/Eehv+1m0PXN7o5zRAea0=";
   };
 
   patches = [
