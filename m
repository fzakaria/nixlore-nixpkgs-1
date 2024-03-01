From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libgeotiff: add missing build dependency
Date: Fri, 01 Mar 2024 12:41:31 +0000
Message-ID: <292568.patch.a32e5f932c18@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568/commits/a32e5f932c1866456ee2dad1ecabd4480e5de006
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgeotiff/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libgeotiff/package.nix b/pkgs/by-name/li/libgeotiff/package.nix
index a8adeb40a962..30d1a94372a1 100644
--- a/pkgs/by-name/li/libgeotiff/package.nix
+++ b/pkgs/by-name/li/libgeotiff/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libtiff
     proj
+    zlib
   ];
 
   #hardeningDisable = [ "format" ];
