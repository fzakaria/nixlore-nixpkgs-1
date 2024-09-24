From: "Jannic" <37243923+jmholzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update python-packages.nix
Date: Tue, 24 Sep 2024 22:55:24 +0000
Message-ID: <344322.patch.d09800c3acde@nixpkgs.nixlore.dev>
In-Reply-To: <344322@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322/commits/d09800c3acde3d96279cb7d9cb85ce4e00e285b5
X-GitHub-Login: jmholzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e741d7b5068e..c3b5922ba553 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16843,10 +16843,7 @@ self: super: with self; {
 
   ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
 
-  ultralytics_thop = callPackage ../development/python-modules/ultralytics_thop {
-    inherit (self) pythonOlder setuptools wheel buildPythonPackage fetchPypi
-      numpy torch;
-  };
+  ultralytics_thop = callPackage ../development/python-modules/ultralytics_thop { };
 
   umalqurra = callPackage ../development/python-modules/umalqurra { };
 
