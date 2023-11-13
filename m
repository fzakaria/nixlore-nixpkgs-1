From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.voluptuous: 0.14.0 -> 0.14.1
Date: Mon, 13 Nov 2023 07:50:06 +0000
Message-ID: <267164.patch.961c5f8499a8@nixpkgs.nixlore.dev>
In-Reply-To: <267164@nixpkgs.nixlore.dev>
References: <267164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267164/commits/961c5f8499a8815d0db97d6b6bf4329a4d1fb623
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alecthomas/voluptuous/compare/refs/tags/0.14.0...0.14.1

Changelog: https://github.com/alecthomas/voluptuous/blob/0.14.1/CHANGELOG.md
---
 pkgs/development/python-modules/voluptuous/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/voluptuous/default.nix b/pkgs/development/python-modules/voluptuous/default.nix
index 2bae89092530..d82008e8e542 100644
--- a/pkgs/development/python-modules/voluptuous/default.nix
+++ b/pkgs/development/python-modules/voluptuous/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "voluptuous";
-  version = "0.14.0";
+  version = "0.14.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "alecthomas";
     repo = "voluptuous";
     rev = "refs/tags/${version}";
-    hash = "sha256-xUVKh9IqOIiZNrGSG87KDQffcBDRMTb1hyfC1OvKK0c=";
+    hash = "sha256-7KXuypcKoqZboHTzoNKK5sYUR57wWGJu6y9zkLecep0=";
   };
 
   nativeCheckInputs = [
