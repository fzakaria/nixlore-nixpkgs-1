From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj_7: mark broken
Date: Tue, 13 May 2025 04:46:49 +0000
Message-ID: <406657.patch.0298304b68ba@nixpkgs.nixlore.dev>
In-Reply-To: <406657@nixpkgs.nixlore.dev>
References: <406657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406657/commits/0298304b68baa328eedd8a901280f377d1a60e8b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/7.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/proj/7.nix b/pkgs/development/libraries/proj/7.nix
index 19f205df4b72..58b54feee0bf 100644
--- a/pkgs/development/libraries/proj/7.nix
+++ b/pkgs/development/libraries/proj/7.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = with lib; {
+    broken = true; # undefined reference to `TIFFReadEncodedStrip'
     description = "Cartographic Projections Library";
     homepage = "https://proj4.org";
     license = licenses.mit;
