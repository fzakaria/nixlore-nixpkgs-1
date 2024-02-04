From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [staging] gnupg 2.4.3 -> 2.4.4
Date: Sun, 04 Feb 2024 14:53:15 +0000
Message-ID: <286302.patch.9da64e0492ce@nixpkgs.nixlore.dev>
In-Reply-To: <286302@nixpkgs.nixlore.dev>
References: <286302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286302/commits/9da64e0492ceb59f7d95d6c18369533afd44a458
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b42437fd010c561ea90df63c88eb78d5a186947e)
---
 pkgs/tools/security/gnupg/24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 5a175c13d0e2..3d5d1cd56a07 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -13,11 +13,11 @@ assert guiSupport -> enableMinimal == false;
 
 stdenv.mkDerivation rec {
   pname = "gnupg";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/${pname}-${version}.tar.bz2";
-    hash = "sha256-onGubXMvb02AwlitnuiN2clMj9wzw+RTKMTXwSa9IZ0=";
+    hash = "sha256-Z+vgFsqQ+naIzmejh+vYLGJh6ViX23sj3yT/M1voW8Y=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
