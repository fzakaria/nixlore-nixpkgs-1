From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 20.0.0-git-2024-09-09 -> 20.0.0-git-2024-09-16
Date: Tue, 17 Sep 2024 01:59:21 +0000
Message-ID: <342432.patch.9fdc0cc04c5f@nixpkgs.nixlore.dev>
In-Reply-To: <342432@nixpkgs.nixlore.dev>
References: <342432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342432/commits/9fdc0cc04c5f5b087b3486213e8b2f40bace8804
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index ee5efdb22bf1..4924dd11003f 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -25,9 +25,9 @@ let
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.0-rc3".officialRelease.sha256 = "sha256-SRonSpXt1pH6Xk+rQZk9mrfMdvYIvOImwUfMUu3sBgs=";
     "20.0.0-git".gitRelease = {
-      rev = "ffcff4af59712792712b33648f8ea148b299c364";
-      rev-version = "20.0.0-unstable-2024-09-09";
-      sha256 = "sha256-RVxezpWFDH4prmaLhm0ASlpRwnMdmLqcZMsp2RiXq8I=";
+      rev = "48498ec7a4ded9f1bf813051abdc54c3e5b66fa7";
+      rev-version = "20.0.0-unstable-2024-09-16";
+      sha256 = "sha256-kybEr4T6vA4F9wtWdFf0QagVYU3tUvaXiSzPsxBkVUI=";
     };
   } // llvmVersions;
 
