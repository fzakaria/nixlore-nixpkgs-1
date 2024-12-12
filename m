From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] hipfft: Update
Date: Thu, 12 Dec 2024 01:59:23 +0000
Message-ID: <364423.patch.044c6550f7a9@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/044c6550f7a9b2e0a997ce968e33579f2eb34536
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/hipfft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hipfft/default.nix b/pkgs/development/rocm-modules/6/hipfft/default.nix
index 900fd9f6f79e..8462e0d17393 100644
--- a/pkgs/development/rocm-modules/6/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/6/hipfft/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfft";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipFFT";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-4qhs/AURM8XEWvrWAKQ/DYL2zMzV0pe63zMX/7sg1oQ=";
+    hash = "sha256-lmp3/JDkfDwTBI9T8lmHR0tyF4vfooF3jDRbZxs+/2Q=";
     fetchSubmodules = true;
   };
 
