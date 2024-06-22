From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bambu-studio: 01.09.00.70 -> 01.09.03.50
Date: Sat, 22 Jun 2024 07:04:05 +0000
Message-ID: <321685.patch.2e1a33acc54b@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685/commits/2e1a33acc54bbe65d931491045a971929214e26d
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bambu-studio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 70812441d348..1c2be45b6602 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   openexr,
+  opencv,
   jemalloc,
   c-blosc,
   binutils,
@@ -65,13 +66,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bambu-studio";
-  version = "01.09.00.70";
+  version = "01.09.03.50";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
     rev = "v${version}";
-    hash = "sha256-RBctBhKo7mjxsP7OJhGfoU1eIiGVuMiAqwwSU+gsMds=";
+    hash = "sha256-B8p2FNe5vuDNo6Uw3bjYyPykXe0mUOLvWkTBYmRBKUo=";
   };
 
   nativeBuildInputs = [
@@ -107,6 +108,7 @@ stdenv.mkDerivation rec {
     mpfr
     nlopt
     opencascade-occt
+    opencv
     openvdb_tbb_2021_8
     pcre
     tbb_2021_11
