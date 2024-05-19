From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openjump: use `makeBinaryWrapper`
Date: Sun, 19 May 2024 08:15:50 +0000
Message-ID: <312832.patch.03dc987e7c69@nixpkgs.nixlore.dev>
In-Reply-To: <312832@nixpkgs.nixlore.dev>
References: <312832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312832/commits/03dc987e7c6992d58892782b80728ae9293978c4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openjump/package.nix b/pkgs/by-name/op/openjump/package.nix
index e78fcc76e855..f527bdd11aba 100644
--- a/pkgs/by-name/op/openjump/package.nix
+++ b/pkgs/by-name/op/openjump/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   unzip,
-  makeWrapper,
+  makeBinaryWrapper,
   coreutils,
   gawk,
   which,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     unzip
   ];
 
