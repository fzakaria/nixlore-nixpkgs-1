From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-06-29 -> 21.0.0-unstable-2025-07-06
Date: Mon, 07 Jul 2025 11:03:29 +0000
Message-ID: <423171.patch.9545c498d3b0@nixpkgs.nixlore.dev>
In-Reply-To: <423171@nixpkgs.nixlore.dev>
References: <423171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423171/commits/9545c498d3b0ff4a87717c49f1ddd901fc6e368e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9b9074384b7dcc042bba2db50f46847cc5d0656)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index e729f60d6ac4..850a58fa594b 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.6".officialRelease.sha256 = "sha256-PfCzECiCM+k0hHqEUSr1TSpnII5nqIxg+Z8ICjmMj0Y=";
     "21.0.0-git".gitRelease = {
-      rev = "2d94c08d03ada0a4d3c30a93594d0381946aa85a";
-      rev-version = "21.0.0-unstable-2025-06-29";
-      sha256 = "sha256-waAXH17LNrzbq4kJ1u9EUpYGDky8iEVVCsYpthOrgMY=";
+      rev = "be4cd9f4da981af3b93a180239cd631910b542d8";
+      rev-version = "21.0.0-unstable-2025-07-06";
+      sha256 = "sha256-cNJL0374m1LL5G7aS9CO/ufild5wfvhXcqwhqJXUZYA=";
     };
   } // llvmVersions;
 
