From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 2025-03-09 -> 2025-03-16
Date: Mon, 17 Mar 2025 03:07:08 +0000
Message-ID: <390562.patch.171059344f5a@nixpkgs.nixlore.dev>
In-Reply-To: <390562@nixpkgs.nixlore.dev>
References: <390562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390562/commits/171059344f5a2ddd42bde3b52a65ff19dde16b12
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 28bfcb703647..b45181925944 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -32,9 +32,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.0-rc3".officialRelease.sha256 = "sha256-mLSBoyq24FD+khynC6sC5IkDFqizgAn07lR9+ZRXlV0=";
     "21.0.0-git".gitRelease = {
-      rev = "58fc4b13cb5ff7e877c52c11f71328ed12e6a89c";
-      rev-version = "21.0.0-unstable-2025-03-09";
-      sha256 = "sha256-ioZubgLW+GpnA3DPe01YDxELnIJhXDGskCUAKZlDvUo=";
+      rev = "4fde8c341f9166e6ec6dff6e7704be175e382f5b";
+      rev-version = "21.0.0-unstable-2025-03-16";
+      sha256 = "sha256-LOQdDYbWvPfUxaR7G3UFQlGzmwaUxHuLDOXgixKB18g=";
     };
   } // llvmVersions;
 
