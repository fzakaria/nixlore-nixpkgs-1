From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mlxbf-bootimages: 4.10.0-13520 -> 4.11.0-13611
Date: Mon, 07 Jul 2025 07:31:35 +0000
Message-ID: <423129.patch.fe748ee89180@nixpkgs.nixlore.dev>
In-Reply-To: <423129@nixpkgs.nixlore.dev>
References: <423129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423129/commits/fe748ee89180b3b64f282ccbc3609c93cd81133d
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to current revision. No good changelog found.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/ml/mlxbf-bootimages/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mlxbf-bootimages/package.nix b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
index 63a8317bc572..d95122cef9e9 100644
--- a/pkgs/by-name/ml/mlxbf-bootimages/package.nix
+++ b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mlxbf-bootimages";
-  version = "4.10.0-13520";
+  version = "4.11.0-13611";
 
   src = fetchurl {
     url = "https://linux.mellanox.com/public/repo/bluefield/${version}/bootimages/prod/${pname}-signed_${version}_arm64.deb";
-    hash = "sha256-lPclxhKmn1hvGXWI1A+Q1yXK7FZzKUcOtBoXG6KRsCA=";
+    hash = "sha256-bZpZ6qnC3Q/BuOngS4ZoU6vjeekPjVom0KdDoJF5iko=";
   };
 
   nativeBuildInputs = [
