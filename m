From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 19.0.0-git-2024-07-21 -> 20.0.0-git-2024-07-28
Date: Mon, 29 Jul 2024 02:13:14 +0000
Message-ID: <330757.patch.811f87c5d5fe@nixpkgs.nixlore.dev>
In-Reply-To: <330757@nixpkgs.nixlore.dev>
References: <330757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330757/commits/811f87c5d5feedf081121ba2fe31a4342b54efac
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index eeab3a598cc0..6e7e9bd19422 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -23,10 +23,10 @@ let
     "17.0.6".officialRelease.sha256 = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.0-rc1".officialRelease.sha256 = "sha256-uaM+CKE+l+ksLtfhVMTLXbLlu+lUZScf+ucBcRENSDM=";
-    "19.0.0-git".gitRelease = {
-      rev = "d15ada24b1fbbd72776022383a5c557a1a056413";
-      rev-version = "19.0.0-unstable-2024-07-21";
-      sha256 = "sha256-ZvsHGgbcSwE0Ko8KjvRzKQLkig6VcQD7/A2XClq+kt0=";
+    "20.0.0-git".gitRelease = {
+      rev = "62e9f40949ddc52e9660b25ab146bd5d9b39ad88";
+      rev-version = "20.0.0-unstable-2024-07-28";
+      sha256 = "sha256-MBNhBdY+fLrxUxWACqDLBoEEDCCaHOtbBeM5/f8SEf4=";
     };
   } // llvmVersions;
 
