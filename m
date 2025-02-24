From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 2025-02-17 -> 2025-02-23
Date: Mon, 24 Feb 2025 03:10:43 +0000
Message-ID: <384663.patch.7ce99893c78f@nixpkgs.nixlore.dev>
In-Reply-To: <384663@nixpkgs.nixlore.dev>
References: <384663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384663/commits/7ce99893c78fa705b2817a17fdc1430406dc7b2d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index efedb085e94e..33fba80e6303 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -32,9 +32,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.0-rc2".officialRelease.sha256 = "sha256-lBx+MWfYBM6XSJozacALMGlo0DUUWqnsBQyO8lDljSo=";
     "21.0.0-git".gitRelease = {
-      rev = "ef9f0b3c414a5d55e694829514d7b2ff8736d3c3";
-      rev-version = "21.0.0-unstable-2025-02-17";
-      sha256 = "sha256-EpMIADP2aIY68Ys1/Sl6hg1ew0An9ik0c17anxBEl1w=";
+      rev = "4d928d5b5858de18f47f68c0d309dafd24cea875";
+      rev-version = "21.0.0-unstable-2025-02-23";
+      sha256 = "sha256-wR/PuKdQhCVC0ONnJ/KUIcE6fUSkm0ZEeyhF4B9ZFA4=";
     };
   } // llvmVersions;
 
