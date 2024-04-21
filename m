From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xdg-desktop-portal: 1.18.1 -> 1.18.2
Date: Sun, 21 Apr 2024 13:20:44 +0000
Message-ID: <305737.patch.e6d9dc40d1fa@nixpkgs.nixlore.dev>
In-Reply-To: <305737@nixpkgs.nixlore.dev>
References: <305737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305737/commits/e6d9dc40d1faec9d83d0d3bec0a5eb3a097cf38d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/flatpak/xdg-desktop-portal/releases/tag/1.18.2
(cherry picked from commit f82f2cc1de5cb196d16be7f3c16620d4c25d8625)
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 1c31a6daaac9..f9de8c40e0db 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -31,7 +31,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal";
-  version = "1.18.1";
+  version = "1.18.2";
 
   outputs = [ "out" "installedTests" ];
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "flatpak";
     repo = "xdg-desktop-portal";
     rev = finalAttrs.version;
-    sha256 = "sha256-S4I578gX1ONbixWGcQLY3WqzACoVfAtLuOFBhh36hFY=";
+    hash = "sha256-Pd5IKrVp/OOE10Ozy4R3XbubVc6iz0znG+YB0Uu+68E=";
   };
 
   patches = [
