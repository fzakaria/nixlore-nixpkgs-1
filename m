From: "Yugen" <yugen.m7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] - changed package name and improved long description
Date: Sat, 21 Sep 2024 08:10:02 +0000
Message-ID: <343451.patch.ad3f191f14ea@nixpkgs.nixlore.dev>
In-Reply-To: <343451@nixpkgs.nixlore.dev>
References: <343451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343451/commits/ad3f191f14ea1f2c6e6b6026c73fad1cc59224d2
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunistring091/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libunistring091/default.nix b/pkgs/development/libraries/libunistring091/default.nix
index 9ccd8dce111d..80db7ac2920c 100644
--- a/pkgs/development/libraries/libunistring091/default.nix
+++ b/pkgs/development/libraries/libunistring091/default.nix
@@ -13,7 +13,7 @@
 # files.
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "libunistring";
+  pname = "libunistring091";
   version = "0.9.10";
 
   src = fetchurl {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Unicode string library";
 
     longDescription = ''
-      This library of downgraded version 0.9.1 provide missing dependencies which is no longer provided in the latest releases.
+      This downgraded version 0.9.1 of library 'libunistring' provides missing dependencies which is no longer provided in the latest releases.
       Such as: libunistring.so.2
    '';
 
