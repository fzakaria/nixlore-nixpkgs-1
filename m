From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-04-27 -> 21.0.0-unstable-2025-05-04
Date: Mon, 05 May 2025 04:05:24 +0000
Message-ID: <404271.patch.b21c692cd609@nixpkgs.nixlore.dev>
In-Reply-To: <404271@nixpkgs.nixlore.dev>
References: <404271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404271/commits/b21c692cd6093fda279666ef667feb57638854c3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 67695cc82da7..5f4f4c70d05d 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.3".officialRelease.sha256 = "sha256-sOl90iRBlD+DGJs72JrP9cJz6XmWs/5PL+uW4nt6LA0=";
     "21.0.0-git".gitRelease = {
-      rev = "ed95624e208e5bf7c3eeadfccee0fb6060a4ca98";
-      rev-version = "21.0.0-unstable-2025-04-27";
-      sha256 = "sha256-L7H/+V+rdhddNLPEbn9h4cRy+ioxUYxuMMhvORB5Q6s=";
+      rev = "b3e8b21c57cc5549767d21a2be43baeec431c6f7";
+      rev-version = "21.0.0-unstable-2025-05-04";
+      sha256 = "sha256-4fe6xaE5FEvHRFDcs9mNE08b54Cq3lzEezyI2hs2e/8=";
     };
   } // llvmVersions;
 
