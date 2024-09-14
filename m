From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.automat: 22.10.0 -> 24.8.1
Date: Sat, 14 Sep 2024 11:31:08 +0000
Message-ID: <341809.patch.8e34ee517487@nixpkgs.nixlore.dev>
In-Reply-To: <341809@nixpkgs.nixlore.dev>
References: <341809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341809/commits/8e34ee517487475875899533dab255ae4cc2a4f9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automat/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/automat/default.nix b/pkgs/development/python-modules/automat/default.nix
index 05d612256e43..7833eb27f57c 100644
--- a/pkgs/development/python-modules/automat/default.nix
+++ b/pkgs/development/python-modules/automat/default.nix
@@ -11,14 +11,13 @@
 
 let
   automat = buildPythonPackage rec {
-    version = "22.10.0";
-    format = "setuptools";
+    version = "24.8.1";
+    format = "pyproject";
     pname = "automat";
 
     src = fetchPypi {
-      pname = "Automat";
-      inherit version;
-      hash = "sha256-5WvrhO2tGdzBHTDo2biV913ute9elrhKRnBms7hLsE4=";
+      inherit pname version;
+      hash = "sha256-s0Inz2P2MluK0jme3ngGdQg+Q5sgwyPTdjc9juYwbYg=";
     };
 
     nativeBuildInputs = [ setuptools-scm ];
