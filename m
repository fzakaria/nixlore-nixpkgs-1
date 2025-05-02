From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.petsc4py: 3.23.0 -> 3.23.1
Date: Fri, 02 May 2025 00:55:25 +0000
Message-ID: <403503.patch.0b2a874046b2@nixpkgs.nixlore.dev>
In-Reply-To: <403503@nixpkgs.nixlore.dev>
References: <403503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403503/commits/0b2a874046b2e6f58b047fbe5edf15e3e7b2e5dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index d394c69ce2c4..77fbac4f0286 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -104,11 +104,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "petsc";
-  version = "3.23.0";
+  version = "3.23.1";
 
   src = fetchzip {
     url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-OcI4iyDOR0YTVV+JoOhbfutoW00EmfapNaMnD/JJFsI=";
+    hash = "sha256-ipaS8Lu3sHAARsq5lRzguh8CfzolmrZkV3/t6Qu+EbU=";
   };
 
   strictDeps = true;
