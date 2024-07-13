From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocis-bin: 5.0.5 -> 6.1.0
Date: Sat, 13 Jul 2024 11:49:03 +0000
Message-ID: <326796.patch.bb4673f83a51@nixpkgs.nixlore.dev>
In-Reply-To: <326796@nixpkgs.nixlore.dev>
References: <326796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326796/commits/bb4673f83a51af5aef45b91b7d8127305000e17f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocis-bin/package.nix b/pkgs/by-name/oc/ocis-bin/package.nix
index f64625b7a5ee..76209bb9e343 100644
--- a/pkgs/by-name/oc/ocis-bin/package.nix
+++ b/pkgs/by-name/oc/ocis-bin/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocis-bin";
-  version = "5.0.5";
+  version = "6.1.0";
   system =
     if stdenv.isLinux && stdenv.isx86_64 then
       "linux-amd64"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
       if stdenv.isLinux && stdenv.isAarch64 then
         "sha256-OdtT9NOhh0Fkk+8CDic0NWWbGflk3FcuKB60OycJU5E="
       else if stdenv.isLinux && stdenv.isx86_64 then
-        "sha256-YAIhtHv/cO4yFpkWoRNMf6t4+ifMtGPTcYu84ZMvfD4="
+        "sha256-O/08Kj4O/UFomY8cmpzn0AdaS1gl6QvToeHlE/W9lYw="
       else
         builtins.throw "Unsupported platform, please contact Nixpkgs maintainers for ocis package";
   };
