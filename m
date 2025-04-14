From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.craft-parts: 2.7.0 -> 2.8.0
Date: Mon, 14 Apr 2025 13:35:59 +0000
Message-ID: <398565.patch.5eab2f5385da@nixpkgs.nixlore.dev>
In-Reply-To: <398565@nixpkgs.nixlore.dev>
References: <398565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398565/commits/5eab2f5385dad8800901d3d6d11f6be9bb7cb635
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-parts/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index c3601041d17c..585e66d25fa1 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -9,6 +9,7 @@
   pyyaml,
   requests,
   requests-unixsocket,
+  pyfakefs,
   pytestCheckHook,
   pytest-check,
   pytest-mock,
@@ -28,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "craft-parts";
-  version = "2.7.0";
+  version = "2.8.0";
 
   pyproject = true;
 
@@ -36,7 +37,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-parts";
     tag = version;
-    hash = "sha256-Diu8cHy3tRWsyI7mPsAcYREK9nUG7tzasmZYAARzpXU=";
+    hash = "sha256-1SnT/yB6vJm82yhszBRjeph13B91KYap8/KR4L9VcjM=";
   };
 
   patches = [ ./bash-path.patch ];
@@ -67,6 +68,7 @@ buildPythonPackage rec {
     jdk
     jsonschema
     maven
+    pyfakefs
     pytest-check
     pytest-mock
     pytest-subprocess
