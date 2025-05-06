From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asn1: 3.0.0 -> 3.0.1
Date: Tue, 06 May 2025 22:23:49 +0000
Message-ID: <404768.patch.eac32d1e4795@nixpkgs.nixlore.dev>
In-Reply-To: <404768@nixpkgs.nixlore.dev>
References: <404768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404768/commits/eac32d1e479508398fa1bd35697503b6eb403735
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrivet/python-asn1/compare/refs/tags/v3.0.0...refs/tags/v3.0.1

Changelog: https://github.com/andrivet/python-asn1/blob/v3.0.1/CHANGELOG.rst
---
 pkgs/development/python-modules/asn1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asn1/default.nix b/pkgs/development/python-modules/asn1/default.nix
index 640e10ba4c4e..07d6fd02be44 100644
--- a/pkgs/development/python-modules/asn1/default.nix
+++ b/pkgs/development/python-modules/asn1/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "asn1";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "andrivet";
     repo = "python-asn1";
     tag = "v${version}";
-    hash = "sha256-OVDhA5ClnwJJwZw0oinAUUDBN/s2ECgHXEww+8hB/fQ=";
+    hash = "sha256-aICQO2pAZKO+F9o5/sPyZGtIAlXaOUxe9qkb6sQX60U=";
   };
 
   build-system = [ setuptools ];
