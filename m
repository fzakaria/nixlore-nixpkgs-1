From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/il/ilmbase/package.nix
Date: Sat, 12 Apr 2025 22:08:09 +0000
Message-ID: <398224.patch.b8e65b7ae3d4@nixpkgs.nixlore.dev>
In-Reply-To: <398224@nixpkgs.nixlore.dev>
References: <398224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398224/commits/b8e65b7ae3d4906fbc6fff418de6e1d091e57d90
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 pkgs/by-name/il/ilmbase/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/ilmbase/package.nix b/pkgs/by-name/il/ilmbase/package.nix
index 01d8f4c5da5f..74fcb9fe9a57 100644
--- a/pkgs/by-name/il/ilmbase/package.nix
+++ b/pkgs/by-name/il/ilmbase/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "A library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
+    description = "Library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
     homepage = "https://www.openexr.com/";
     license = licenses.bsd3;
     platforms = platforms.all;
