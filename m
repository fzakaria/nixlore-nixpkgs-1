From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-03-23 -> 21.0.0-unstable-2025-03-30
Date: Mon, 31 Mar 2025 03:54:45 +0000
Message-ID: <394785.patch.e481ec6579f5@nixpkgs.nixlore.dev>
In-Reply-To: <394785@nixpkgs.nixlore.dev>
References: <394785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394785/commits/e481ec6579f51e684486b0b6029b0a874536956c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 8aa6891e0f83..9acf01f2f60d 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.1".officialRelease.sha256 = "sha256-hDFYi5wAUDQ8xfjvbGFi05KdawrN9lwrrSC8AcTpCEE=";
     "21.0.0-git".gitRelease = {
-      rev = "b32cf756994cbab83e50b9d84df03d5ee03f31f8";
-      rev-version = "21.0.0-unstable-2025-03-23";
-      sha256 = "sha256-6PuKOT8TozoOcN1muWt08jHGLMQTogtMOQIFa8TTQoY=";
+      rev = "65734de9b93bef5b3211298b4fcc5dc79d18d31e";
+      rev-version = "21.0.0-unstable-2025-03-30";
+      sha256 = "sha256-v7/Goj8lc+8AUX/nJeqRcaudZAQoAwBZ9FtrDYX87ns=";
     };
   } // llvmVersions;
 
