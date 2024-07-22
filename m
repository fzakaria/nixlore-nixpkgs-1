From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 19.0.0-git-2024-07-14 -> 19.0.0-git-2024-07-21
Date: Mon, 22 Jul 2024 03:20:04 +0000
Message-ID: <329058.patch.3827d51c23b9@nixpkgs.nixlore.dev>
In-Reply-To: <329058@nixpkgs.nixlore.dev>
References: <329058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329058/commits/3827d51c23b9799323c180bc0d528b80ef365ad9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index f6f96c04ae35..a4b8b548a0bd 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -23,9 +23,9 @@ let
     "17.0.6".officialRelease.sha256 = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.0.0-git".gitRelease = {
-      rev = "8da3852f44c64ac4535128741695b9e9d8ee27ef";
-      rev-version = "19.0.0-unstable-2024-07-14";
-      sha256 = "sha256-yGmbzueu1kkfGbQaIG+ImnpIS+RwaUl/Gx/+1w6SHRc=";
+      rev = "d15ada24b1fbbd72776022383a5c557a1a056413";
+      rev-version = "19.0.0-unstable-2024-07-21";
+      sha256 = "sha256-ZvsHGgbcSwE0Ko8KjvRzKQLkig6VcQD7/A2XClq+kt0=";
     };
   } // llvmVersions;
 
