From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.clang-ocl: 6.0.2 -> 6.1.1
Date: Sat, 20 Apr 2024 16:49:44 +0000
Message-ID: <305585.patch.fe5583da0941@nixpkgs.nixlore.dev>
In-Reply-To: <305585@nixpkgs.nixlore.dev>
References: <305585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305585/commits/fe5583da09412b5af5d985890c97051de137a7f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clang-ocl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clang-ocl/default.nix b/pkgs/development/rocm-modules/6/clang-ocl/default.nix
index 7d366e53ae56..3c9a81b4291b 100644
--- a/pkgs/development/rocm-modules/6/clang-ocl/default.nix
+++ b/pkgs/development/rocm-modules/6/clang-ocl/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clang-ocl";
-  version = "6.0.2";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "clang-ocl";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-uMSvcVJj+me2E+7FsXZ4l4hTcK6uKEegXpkHGcuist0=";
+    hash = "sha256-rf40IXxJH6ZppgIXLOtvwj/B26as3CjlopS/Qx7exJ8=";
   };
 
   nativeBuildInputs = [
