From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.asn1tools: 0.166.0 -> 0.167.0
Date: Fri, 11 Oct 2024 15:54:28 +0000
Message-ID: <347949.patch.4747113be6a9@nixpkgs.nixlore.dev>
In-Reply-To: <347949@nixpkgs.nixlore.dev>
References: <347949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347949/commits/4747113be6a9e59613f393b611fe24abf546f78c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eerimoq/asn1tools/compare/refs/tags/0.166.0...0.167.0

Changelog: https://github.com/eerimoq/asn1tools/releases/tag/0.167.0
---
 pkgs/development/python-modules/asn1tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
index cd0b3a0895bb..17cf07402684 100644
--- a/pkgs/development/python-modules/asn1tools/default.nix
+++ b/pkgs/development/python-modules/asn1tools/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "asn1tools";
-  version = "0.166.0";
+  version = "0.167.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "eerimoq";
     repo = "asn1tools";
     rev = "refs/tags/${version}";
-    hash = "sha256-TWAOML6nsLX3TYqoQ9fcSjrUmC4byXOfczfkmSaSa0k=";
+    hash = "sha256-86bdBYlAVJfd3EY8s0t6ZDRA/qZVWuHD4Jxa1n1Ke5E=";
   };
 
   nativeBuildInputs = [ setuptools ];
