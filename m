From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydeako: 0.5.4 -> 0.6.0
Date: Fri, 06 Dec 2024 12:50:45 +0000
Message-ID: <362396.patch.3c4eb3c7cad7@nixpkgs.nixlore.dev>
In-Reply-To: <362396@nixpkgs.nixlore.dev>
References: <362396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362396/commits/3c4eb3c7cad7360e19ee738548657854c06a7b3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeakoLights/pydeako/compare/refs/tags/0.5.4...0.6.0

Changelog: https://github.com/DeakoLights/pydeako/releases/tag/0.6.0
---
 pkgs/development/python-modules/pydeako/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeako/default.nix b/pkgs/development/python-modules/pydeako/default.nix
index 6fabf92f5f84..c386ed1a567e 100644
--- a/pkgs/development/python-modules/pydeako/default.nix
+++ b/pkgs/development/python-modules/pydeako/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pydeako";
-  version = "0.5.4";
+  version = "0.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "DeakoLights";
     repo = "pydeako";
     rev = "refs/tags/${version}";
-    hash = "sha256-Z0H5VhWfjmvvCGTX//hds9dwk2wJSPXckNac1PkQZNA=";
+    hash = "sha256-GEYuVKE3DOXJzCqTW2Ngoi6l0e4JvE9lUnZtjrNXTVk=";
   };
 
   build-system = [ setuptools ];
