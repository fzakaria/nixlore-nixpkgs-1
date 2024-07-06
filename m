From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ulid-transform: 0.9.0 -> 0.10.1
Date: Sat, 06 Jul 2024 09:57:10 +0000
Message-ID: <325006.patch.0154d48ad8fe@nixpkgs.nixlore.dev>
In-Reply-To: <325006@nixpkgs.nixlore.dev>
References: <325006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325006/commits/0154d48ad8fedaed405e52ce70ae797920ae2c08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/ulid-transform/compare/refs/tags/v0.9.0...v0.10.1

Changelog: https://github.com/bdraco/ulid-transform/releases/tag/v0.10.1
---
 pkgs/development/python-modules/ulid-transform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 0f7ae6d0b42c..a7eb70114ff6 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "0.9.0";
+  version = "0.10.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-r9uxPXpmQSsL1rX4d9TH87olFbZugdGdNG++Ygjie1I=";
+    hash = "sha256-VQJYA/bU1EO2bXmEtPkUTiDgE7OiFDAV4+UlUk8jt2k=";
   };
 
   nativeBuildInputs = [
