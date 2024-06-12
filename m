From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] libmatroska: remove unnecessary cmake flag
Date: Wed, 12 Jun 2024 04:21:46 +0000
Message-ID: <319214.patch.5a476aa11c5b@nixpkgs.nixlore.dev>
In-Reply-To: <319214@nixpkgs.nixlore.dev>
References: <319214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319214/commits/5a476aa11c5ba360d49b4779314792bd83580f44
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not exactly sure why this was here?
---
 pkgs/by-name/li/libmatroska/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index bb64b1bb635f..deead5d9a0d4 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -25,10 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libebml ];
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=YES"
-    "-DCMAKE_INSTALL_PREFIX="
-  ];
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=YES" ];
 
   meta = {
     description = "Library to parse Matroska files";
