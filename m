From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] Please enter the commit message for your changes. Lines starting
Date: Thu, 12 Dec 2024 01:59:33 +0000
Message-ID: <364423.patch.7d60fadd3c60@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/7d60fadd3c606b90f00f0670f030601674c728dc
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 37bfcdbac030..871cfd4290b8 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -38,7 +38,7 @@ let
 
 in stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "6.2.4";
+  version = "6.3.0";
 
   outputs = [
     "out"
@@ -49,7 +49,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "clr";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-VFf0kC3mrwiRLY7WWSkCJ/dr9oMNzK2hJocZ55Jwq7o=";
+    hash = "sha256-IPz+3557+O2NLWdKeZieBG/9rcL7CuzEWfaB9MpUdso=";
   };
 
   nativeBuildInputs = [
