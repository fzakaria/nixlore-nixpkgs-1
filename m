From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] python313Packages.spatial-image: 1.2.1 -> 1.2.3
Date: Sun, 12 Jan 2025 17:52:41 +0000
Message-ID: <373248.patch.9aa39320d485@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248/commits/9aa39320d4857ecac0425e413998988cfaba5e0e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spatial-image/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/spatial-image/default.nix b/pkgs/development/python-modules/spatial-image/default.nix
index bd50198af431..9d4c051ba668 100644
--- a/pkgs/development/python-modules/spatial-image/default.nix
+++ b/pkgs/development/python-modules/spatial-image/default.nix
@@ -7,12 +7,12 @@
   pytestCheckHook,
   numpy,
   xarray,
-  xarray-dataclasses,
+  xarray-dataclass,
 }:
 
 buildPythonPackage rec {
   pname = "spatial-image";
-  version = "1.2.1";
+  version = "1.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "spatial-image";
     repo = "spatial-image";
     tag = "v${version}";
-    hash = "sha256-PGc2uey2xcfE0PcYDaCp7U0lgeGL1I6MMP3vbTN+Alk=";
+    hash = "sha256-mhT86v4/5s4dFw9sDYm5Ba7sM0ME9ifN9KEzhxVigOc=";
   };
 
   build-system = [ hatchling ];
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   dependencies = [
     numpy
     xarray
-    xarray-dataclasses
+    xarray-dataclass
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
