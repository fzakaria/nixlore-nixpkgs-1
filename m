From: "Andres Gongora" <mail@andresgongora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix bambu-studio build deps
Date: Thu, 07 Nov 2024 16:44:45 +0000
Message-ID: <354265.patch.dc09b1cd37e5@nixpkgs.nixlore.dev>
In-Reply-To: <354265@nixpkgs.nixlore.dev>
References: <354265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354265/commits/dc09b1cd37e52cf6f97afaa6192892e3006f2751
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andres Gongora <mail@andresgongora.com>
---
 pkgs/applications/misc/bambu-studio/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 82b6de9391b7..3e62298e6ee4 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -6,7 +6,7 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
-  boost179,
+  boost180,
   cereal,
   cgal_5,
   curl,
@@ -28,6 +28,7 @@
   mesa,
   mpfr,
   nlopt,
+  slic3r,
   opencascade-occt_7_6,
   openvdb,
   opencv,
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     binutils
-    boost179
+    boost180
     cereal
     cgal_5
     curl
