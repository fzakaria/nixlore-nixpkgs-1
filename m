From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-03-30 -> 21.0.0-unstable-2025-04-06
Date: Mon, 07 Apr 2025 04:29:47 +0000
Message-ID: <396722.patch.41b3334b3241@nixpkgs.nixlore.dev>
In-Reply-To: <396722@nixpkgs.nixlore.dev>
References: <396722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396722/commits/41b3334b324162434fb5d61ed62f2a2d31d1ad6a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index d256295f2f2a..b0b7068d3c40 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.2".officialRelease.sha256 = "sha256-t30Jh8ckp5qD6XDxtvnSaYiAWbEi6L6hAWh6tN8JjtY=";
     "21.0.0-git".gitRelease = {
-      rev = "65734de9b93bef5b3211298b4fcc5dc79d18d31e";
-      rev-version = "21.0.0-unstable-2025-03-30";
-      sha256 = "sha256-v7/Goj8lc+8AUX/nJeqRcaudZAQoAwBZ9FtrDYX87ns=";
+      rev = "6ce0fd7f74502a75120bef43f12f56e3a5d80dfd";
+      rev-version = "21.0.0-unstable-2025-04-06";
+      sha256 = "sha256-1GjWjJeU/RgXkBBfT6+wcfLnM4O6FiqkppuL+JfjDbI=";
     };
   } // llvmVersions;
 
