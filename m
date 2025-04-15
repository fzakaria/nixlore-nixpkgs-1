From: "Stefan Mayrhofer" <stefan.mayrhofer@dfm-notlicht.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pygobject: 3.50.0 -> 3.52.3
Date: Tue, 15 Apr 2025 13:19:52 +0000
Message-ID: <398860.patch.0f818b44cbd1@nixpkgs.nixlore.dev>
In-Reply-To: <398860@nixpkgs.nixlore.dev>
References: <398860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398860/commits/0f818b44cbd17c2404e338e9ec1105c58e465272
X-GitHub-Login: Stefichen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pygobject to version 3.52.3
---
 pkgs/development/python-modules/pygobject/3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 88dfb1e1abb3..9cf4bc88f77a 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pygobject";
-  version = "3.50.0";
+  version = "3.52.3";
 
   outputs = [
     "out"
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   format = "other";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-jYNudbWogdRX7hYiyuSjK826KKC6ViGTrbO7tHJHIhI=";
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
+    hash = "sha256-AOQn0pHpV0Yqj61lmp+ci+d2/4Kot2vfQC8eruwIbYI=";
   };
 
   depsBuildBuild = [ pkg-config ];
