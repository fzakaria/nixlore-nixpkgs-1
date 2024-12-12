From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] drop clang-ocl
Date: Thu, 12 Dec 2024 01:59:19 +0000
Message-ID: <364423.patch.529a990e2c0f@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/529a990e2c0f3e7e10308ad63c58ba8b0bfea0ef
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/miopen/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 76cab2267362..2c06a9ee6edf 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -11,7 +11,6 @@
 , rocmlir
 , clr
 , clang-tools-extra
-, clang-ocl
 , composable_kernel
 , frugally-deep
 , rocm-docs-core
@@ -142,7 +141,6 @@ in stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     rocblas
     rocmlir
-    clang-ocl
     composable_kernel
     half
     boost
