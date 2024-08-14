From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 20.0.0-git-2024-08-04 -> 20.0.0-git-2024-08-13
Date: Wed, 14 Aug 2024 04:27:55 +0000
Message-ID: <334538.patch.0fefb5a6ce08@nixpkgs.nixlore.dev>
In-Reply-To: <334538@nixpkgs.nixlore.dev>
References: <334538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334538/commits/0fefb5a6ce08ebc3835c0ad49e664b28e6aa5587
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 5eb28661e992..2661502f5ca3 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -24,9 +24,9 @@ let
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.0-rc1".officialRelease.sha256 = "sha256-uaM+CKE+l+ksLtfhVMTLXbLlu+lUZScf+ucBcRENSDM=";
     "20.0.0-git".gitRelease = {
-      rev = "5f7e921fe3b5402127868faf5855a835cf238196";
-      rev-version = "20.0.0-unstable-2024-08-04";
-      sha256 = "sha256-gW5yPHqmM3sbL9KCt7oXHG8I1ECdKAxNlSZkubve60A=";
+      rev = "4f5d866af7fed0de1671a68530d3023e9762b71e";
+      rev-version = "20.0.0-unstable-2024-08-13";
+      sha256 = "sha256-gr1DjZHfJlyGRDwkK7B82agTF8lRlYmCprcb/O4Do9E=";
     };
   } // llvmVersions;
 
