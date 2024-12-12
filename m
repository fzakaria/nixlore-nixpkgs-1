From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] llvm: bump
Date: Thu, 12 Dec 2024 01:59:31 +0000
Message-ID: <364423.patch.66522de2ec43@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/66522de2ec430fa268a04d71ea3c3abfc0f1d60a
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index 4e30fe85971a..6cea7e8e0a7d 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -62,7 +62,7 @@ let
   llvmTargetsToBuild' = [ "AMDGPU" ] ++ builtins.map inferNativeTarget llvmTargetsToBuild;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-llvm-${targetName}${nameSuffix}";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -79,7 +79,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "llvm-project";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-SO9Rnt7Jd+suwblf2gXMTqanxytNeWdFmY31xNDv6ZU=";
+    hash = "sha256-AaSrA6YW60bmpaP1DI5eeNHcMzwdKysV79OV6Ct9sPY=";
   };
 
   nativeBuildInputs = [
