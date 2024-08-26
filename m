From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 20.0.0-git-2024-08-13 -> 20.0.0-git-2024-08-25
Date: Mon, 26 Aug 2024 04:48:11 +0000
Message-ID: <337395.patch.7b6f5058cff4@nixpkgs.nixlore.dev>
In-Reply-To: <337395@nixpkgs.nixlore.dev>
References: <337395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337395/commits/7b6f5058cff4df8c5b63156a2b25813f708cd3cb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 8df9d56f0947..7b1fc3efebfb 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -25,9 +25,9 @@ let
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.0-rc3".officialRelease.sha256 = "sha256-SRonSpXt1pH6Xk+rQZk9mrfMdvYIvOImwUfMUu3sBgs=";
     "20.0.0-git".gitRelease = {
-      rev = "4f5d866af7fed0de1671a68530d3023e9762b71e";
-      rev-version = "20.0.0-unstable-2024-08-13";
-      sha256 = "sha256-gr1DjZHfJlyGRDwkK7B82agTF8lRlYmCprcb/O4Do9E=";
+      rev = "2579b411a13799534c8b8a22246134b88ba7785d";
+      rev-version = "20.0.0-unstable-2024-08-25";
+      sha256 = "sha256-/Gymj9bEoaAAH5kWPRflD+lBWyPjWBpYGnQsP5vAlsk=";
     };
   } // llvmVersions;
 
