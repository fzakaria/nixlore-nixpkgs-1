From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 20.0.0-git-2024-09-01 -> 20.0.0-git-2024-09-09
Date: Tue, 10 Sep 2024 03:31:45 +0000
Message-ID: <340924.patch.632c74153fe9@nixpkgs.nixlore.dev>
In-Reply-To: <340924@nixpkgs.nixlore.dev>
References: <340924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340924/commits/632c74153fe903081ae7b80ffb44dc0e8e8f8642
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 490b90e2de04..ee5efdb22bf1 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -25,9 +25,9 @@ let
     "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.0-rc3".officialRelease.sha256 = "sha256-SRonSpXt1pH6Xk+rQZk9mrfMdvYIvOImwUfMUu3sBgs=";
     "20.0.0-git".gitRelease = {
-      rev = "837ee5b46a5f7f898f0de7e46a19600b896a0a1f";
-      rev-version = "20.0.0-unstable-2024-09-01";
-      sha256 = "sha256-GZDc1o7dLhPWrHA/LELsKs5ydHv9gn1bNFMg6Lfjs5Y=";
+      rev = "ffcff4af59712792712b33648f8ea148b299c364";
+      rev-version = "20.0.0-unstable-2024-09-09";
+      sha256 = "sha256-RVxezpWFDH4prmaLhm0ASlpRwnMdmLqcZMsp2RiXq8I=";
     };
   } // llvmVersions;
 
