From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgeotiff: add missing build dependency
Date: Mon, 26 Feb 2024 20:27:11 +0000
Message-ID: <291657.patch.7e4ecd147210@nixpkgs.nixlore.dev>
In-Reply-To: <291657@nixpkgs.nixlore.dev>
References: <291657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291657/commits/7e4ecd147210410caab6d5d6b7b4de136857e0a3
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgeotiff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
index 9b160e6b29e8..5c8864f85d8f 100644
--- a/pkgs/development/libraries/libgeotiff/default.nix
+++ b/pkgs/development/libraries/libgeotiff/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs = [ libtiff proj ];
+  buildInputs = [ libtiff proj zlib ];
 
   #hardeningDisable = [ "format" ];
 
