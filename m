From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-04-06 -> 21.0.0-unstable-2025-04-13
Date: Mon, 14 Apr 2025 02:23:46 +0000
Message-ID: <398488.patch.d2c2edfe84ae@nixpkgs.nixlore.dev>
In-Reply-To: <398488@nixpkgs.nixlore.dev>
References: <398488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398488/commits/d2c2edfe84ae51eabd4f6c0242e30cb22e6747fb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index b0b7068d3c40..ae23102b90a6 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.2".officialRelease.sha256 = "sha256-t30Jh8ckp5qD6XDxtvnSaYiAWbEi6L6hAWh6tN8JjtY=";
     "21.0.0-git".gitRelease = {
-      rev = "6ce0fd7f74502a75120bef43f12f56e3a5d80dfd";
-      rev-version = "21.0.0-unstable-2025-04-06";
-      sha256 = "sha256-1GjWjJeU/RgXkBBfT6+wcfLnM4O6FiqkppuL+JfjDbI=";
+      rev = "ebba554a3211b0b98d3ae33ba70f9d6ceaab6ad4";
+      rev-version = "21.0.0-unstable-2025-04-13";
+      sha256 = "sha256-8LcHMrbt9qlwqbHrv1rwYI3ZC1Y5POHzx5HgyciTPuY=";
     };
   } // llvmVersions;
 
