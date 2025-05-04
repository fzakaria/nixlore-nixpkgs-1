From: "Mateus Alves" <98139059+redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/by-name/sc/scalar/package.nix
Date: Sun, 04 May 2025 23:25:19 +0000
Message-ID: <404242.patch.8ae47c02654b@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/8ae47c02654b3289cae55a753ac2f929f010d2d9
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/sc/scalar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index e843e4b22103..4b0822e75c09 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    description = "Scalar - An open-source API platform: Modern Rest API Client, Beautiful API References, and 1st-Class OpenAPI/Swagger Support";
+    description = "Modern Rest API Client, Beautiful API References, and 1st-Class OpenAPI/Swagger Support";
     homepage = "https://scalar.com";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
