From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] cuda-modules/cuda/overrides: remove unused callPackage arguments
Date: Wed, 10 Jan 2024 02:36:56 +0000
Message-ID: <279952.patch.2b351b2d1c64@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/2b351b2d1c64be6442cf44da597b9f062fd97b65
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 2d40ccd2de9b..963003944f33 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -161,10 +161,7 @@ filterAndCreateOverrides {
   cuda_nvcc =
     {
       backendStdenv,
-      buildPackages,
       cuda_cudart,
-      cudaAtLeast,
-      cudaOlder,
       lib,
       setupCudaHook,
     }:
@@ -262,7 +259,6 @@ filterAndCreateOverrides {
   cuda_demo_suite =
     {
       freeglut,
-      lib,
       libcufft,
       libcurand,
       libGLU,
@@ -307,11 +303,8 @@ filterAndCreateOverrides {
 
   nsight_systems =
     {
-      alsa-lib,
-      boost178,
       cuda_cudart,
       cudaOlder,
-      e2fsprogs,
       gst_all_1,
       lib,
       nss,
