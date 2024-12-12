From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] bump clr
Date: Thu, 12 Dec 2024 01:59:17 +0000
Message-ID: <364423.patch.0347d33c3cfd@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/0347d33c3cfd4697dc4c9f6292441a02ed5cc0ad
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index cae62b55e32b..218a07ffa545 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -38,7 +38,7 @@ let
 
 in stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -49,7 +49,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "clr";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-VFf0kC3mrwiRLY7WWSkCJ/dr9oMNzK2hJocZ55Jwq7o=";
+    hash = "";
   };
 
   nativeBuildInputs = [
