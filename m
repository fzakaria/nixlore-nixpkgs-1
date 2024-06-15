From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.marshmallow: 3.21.1 -> 3.21.3
Date: Sat, 15 Jun 2024 07:22:33 +0000
Message-ID: <320000.patch.8069fa23e344@nixpkgs.nixlore.dev>
In-Reply-To: <320000@nixpkgs.nixlore.dev>
References: <320000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320000/commits/8069fa23e344d73e78cd7814da50f72a30a11340
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marshmallow-code/marshmallow/compare/refs/tags/3.21.1...3.21.3

Changelog: https://github.com/marshmallow-code/marshmallow/blob/3.21.3/CHANGELOG.rst
---
 pkgs/development/python-modules/marshmallow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index 71766217fe63..369e2a6186d0 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "marshmallow";
-  version = "3.21.1";
+  version = "3.21.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "marshmallow-code";
     repo = "marshmallow";
     rev = "refs/tags/${version}";
-    hash = "sha256-KhXasYKooZRokRoFlWKOaQzSUe6tXDtUlrf65eGGUi8=";
+    hash = "sha256-WgquzbhNERq6+0wEgpsUXf2zOOVPxK1ICkX5ElVCYP0=";
   };
 
   nativeBuildInputs = [ flit-core ];
