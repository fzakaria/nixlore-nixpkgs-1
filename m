From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linuxpy: 0.20.0 -> 0.21.0
Date: Wed, 07 May 2025 12:12:27 +0000
Message-ID: <404901.patch.db9d1d526764@nixpkgs.nixlore.dev>
In-Reply-To: <404901@nixpkgs.nixlore.dev>
References: <404901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404901/commits/db9d1d52676461447b33edb2a925cf0c9036305a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linuxpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
index 8668b3a1b288..4b96e11e019f 100644
--- a/pkgs/development/python-modules/linuxpy/default.nix
+++ b/pkgs/development/python-modules/linuxpy/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "linuxpy";
-  version = "0.20.0";
+  version = "0.21.0";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-mNWmzl52GEZUEL3q8cP59qxMduG1ijgsvGoD5ddSG94=";
+    sha256 = "sha256-13TWyTM1FvyAPNUQ4o3yTQHh7ezxysVMiEl+eLDkHGo=";
   };
 
   pythonImportsCheck = [ "linuxpy" ];
