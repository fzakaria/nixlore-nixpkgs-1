From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-02-01 -> 21.0.0-unstable-2025-02-10
Date: Tue, 11 Feb 2025 04:42:13 +0000
Message-ID: <381070.patch.f6427dd4ba2c@nixpkgs.nixlore.dev>
In-Reply-To: <381070@nixpkgs.nixlore.dev>
References: <381070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381070/commits/f6427dd4ba2ce4c679d42052b978c4e59a2b8c7b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 439be465f5de..f2ac815b4b2c 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -32,9 +32,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.0-rc1".officialRelease.sha256 = "sha256-yOczbperlR20+iLoao9g0CR+Ml2mjTCx1cqP/9WOhME=";
     "21.0.0-git".gitRelease = {
-      rev = "312055d1da169f043e65b35fcd62d6d685700114";
-      rev-version = "21.0.0-unstable-2025-02-01";
-      sha256 = "sha256-V14ypUGn7GxzchmKjoSH2oiHDUQa07b4bQWjjRpQKCo=";
+      rev = "c9f1d2cbf18990311ea1287cc154e3784a10a3b0";
+      rev-version = "21.0.0-unstable-2025-02-10";
+      sha256 = "sha256-ggH32zM85geN0c0LPLBv7VAObi67AxPlTJ4YgbT4s7M=";
     };
   } // llvmVersions;
 
