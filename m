From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.image-acquisition: 0.2.2 -> 0.2.6
Date: Sun, 01 Sep 2024 16:39:17 +0000
Message-ID: <338851.patch.54719fedf20e@nixpkgs.nixlore.dev>
In-Reply-To: <338851@nixpkgs.nixlore.dev>
References: <338851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338851/commits/54719fedf20eb62ae17446470bb8deb5d96fec76
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/image-acquisition/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
index e1410fd8368f..b7591b17f7fe 100644
--- a/pkgs/development/octave-modules/image-acquisition/default.nix
+++ b/pkgs/development/octave-modules/image-acquisition/default.nix
@@ -7,11 +7,11 @@
 
 buildOctavePackage rec {
   pname = "image-acquisition";
-  version = "0.2.2";
+  version = "0.2.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1amp6npkddnnz2i5rm6gvn65qrbn0nxzl2cja3dvc2xqg396wrhh";
+    sha256 = "sha256-Uehwk68GZ/M4WL5M3GF++mCPUg3M08Y0gkdO36/yhNI=";
   };
 
   buildInputs = [
