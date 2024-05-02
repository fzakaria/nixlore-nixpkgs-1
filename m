From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.icoextract: 0.1.4 -> 0.1.5
Date: Thu, 02 May 2024 21:10:33 +0000
Message-ID: <308618.patch.7612072e80f4@nixpkgs.nixlore.dev>
In-Reply-To: <308618@nixpkgs.nixlore.dev>
References: <308618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308618/commits/7612072e80f4f4e082e18e982a734fd4c713acde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icoextract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icoextract/default.nix b/pkgs/development/python-modules/icoextract/default.nix
index beb39a32aa39..1ee5e5bb582f 100644
--- a/pkgs/development/python-modules/icoextract/default.nix
+++ b/pkgs/development/python-modules/icoextract/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "icoextract";
-  version = "0.1.4";
+  version = "0.1.5";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     extension = "tar.gz";
-    hash = "sha256-x0GEV0PUbkAzoUJgAqup9bHd7iYttGyzIZNdo8KsFyo=";
+    hash = "sha256-/UxnWNyRNtwI4Rxx97i5QyjeMrUr5Sq+TfLTmU0xWyc=";
   };
 
   propagatedBuildInputs = [
