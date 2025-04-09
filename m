From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlxbf-bootimages: 4.8.0-13249 -> 4.10.0-13520
Date: Wed, 09 Apr 2025 09:02:09 +0000
Message-ID: <397311.patch.60a5746676ba@nixpkgs.nixlore.dev>
In-Reply-To: <397311@nixpkgs.nixlore.dev>
References: <397311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397311/commits/60a5746676ba370e66698ac9cf76e3135e8dfd55
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia does not provide an official changelog.
---
 pkgs/by-name/ml/mlxbf-bootimages/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlxbf-bootimages/package.nix b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
index 46e87a88d32b..63a8317bc572 100644
--- a/pkgs/by-name/ml/mlxbf-bootimages/package.nix
+++ b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mlxbf-bootimages";
-  version = "4.8.0-13249";
+  version = "4.10.0-13520";
 
   src = fetchurl {
     url = "https://linux.mellanox.com/public/repo/bluefield/${version}/bootimages/prod/${pname}-signed_${version}_arm64.deb";
-    hash = "sha256-VwbngA2UpHtvhCmL21qrebVSNG6/4PbkhnVAmERpek0=";
+    hash = "sha256-lPclxhKmn1hvGXWI1A+Q1yXK7FZzKUcOtBoXG6KRsCA=";
   };
 
   nativeBuildInputs = [
