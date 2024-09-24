From: "Jannic" <37243923+jmholzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update python-packages.nix
Date: Tue, 24 Sep 2024 22:55:23 +0000
Message-ID: <344322.patch.42d9aa07a50f@nixpkgs.nixlore.dev>
In-Reply-To: <344322@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322/commits/42d9aa07a50f894ddbe2bab60c6b0747ef00eac4
X-GitHub-Login: jmholzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b862cf612bae..e741d7b5068e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16844,7 +16844,8 @@ self: super: with self; {
   ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
 
   ultralytics_thop = callPackage ../development/python-modules/ultralytics_thop {
-    inherit (self) pythonOlder setuptools wheel buildPythonPackage fetchPypi numpy torch;
+    inherit (self) pythonOlder setuptools wheel buildPythonPackage fetchPypi
+      numpy torch;
   };
 
   umalqurra = callPackage ../development/python-modules/umalqurra { };
