From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petsc: 3.23.0 -> 3.23.1
Date: Thu, 01 May 2025 14:05:54 +0000
Message-ID: <403321.patch.4fe14a70547a@nixpkgs.nixlore.dev>
In-Reply-To: <403321@nixpkgs.nixlore.dev>
References: <403321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403321/commits/4fe14a70547ac74313313ac10b71d18f9fd3a16c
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
