From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jigasi: 1.1-311-g3de47d0 -> 1.1-374-g0ab957c, fix build
Date: Tue, 25 Mar 2025 19:25:40 +0000
Message-ID: <393176.patch.c6f8c2dbbdeb@nixpkgs.nixlore.dev>
In-Reply-To: <393176@nixpkgs.nixlore.dev>
References: <393176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393176/commits/c6f8c2dbbdeb51800e89bff602ac639938d05abc
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jigasi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jigasi/package.nix b/pkgs/by-name/ji/jigasi/package.nix
index a0a0ca2b2fa7..e50e675bbccd 100644
--- a/pkgs/by-name/ji/jigasi/package.nix
+++ b/pkgs/by-name/ji/jigasi/package.nix
@@ -9,10 +9,10 @@
 
 let
   pname = "jigasi";
-  version = "1.1-311-g3de47d0";
+  version = "1.1-374-g0ab957c";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    hash = "sha256-pwUgkId7AHFjbqYo02fBgm0gsiMqEz+wvwkdy6sgTD0=";
+    hash = "sha256-FLIIQbAjNNoCF6OBV8fpRSX/Xv5PfpP4ztvYElTfhXg=";
   };
 in
 stdenv.mkDerivation {
