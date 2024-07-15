From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 19.0.0-git-2024-07-08 -> 19.0.0-git-2024-07-14
Date: Mon, 15 Jul 2024 04:52:05 +0000
Message-ID: <327255.patch.d94a7ad3484f@nixpkgs.nixlore.dev>
In-Reply-To: <327255@nixpkgs.nixlore.dev>
References: <327255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327255/commits/d94a7ad3484f11f966a1b69449e447938e94570c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index ea0bba9d6ff3..f6f96c04ae35 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -23,9 +23,9 @@ let
     "17.0.6".officialRelease.sha256 = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.0.0-git".gitRelease = {
-      rev = "3f83a69bcb2c6b5fa3efbc41d1822e6fa69a6620";
-      rev-version = "19.0.0-unstable-2024-07-08";
-      sha256 = "sha256-nAKAm2sQrwOT+IKnKTv53O8QBm0iNF/j257OVRwjVXU=";
+      rev = "8da3852f44c64ac4535128741695b9e9d8ee27ef";
+      rev-version = "19.0.0-unstable-2024-07-14";
+      sha256 = "sha256-yGmbzueu1kkfGbQaIG+ImnpIS+RwaUl/Gx/+1w6SHRc=";
     };
   } // llvmVersions;
 
