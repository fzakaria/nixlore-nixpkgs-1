From: "Josh Bode" <joshbode@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keyring: 25.4.0 -> 25.4.1
Date: Tue, 08 Oct 2024 11:56:16 +0000
Message-ID: <347278.patch.d6785c52b354@nixpkgs.nixlore.dev>
In-Reply-To: <347278@nixpkgs.nixlore.dev>
References: <347278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347278/commits/d6785c52b3541c2e3f903784273dc7e9b697a42f
X-GitHub-Login: joshbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/keyring/compare/refs/tags/v25.4.0...v25.4.1

Changelog: https://github.com/jaraco/keyring/blob/v25.4.1/NEWS.rst
---
 pkgs/development/python-modules/keyring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index 45166fb322b2..b18c84866227 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "keyring";
-  version = "25.4.0";
+  version = "25.4.1";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "jaraco";
     repo = "keyring";
     rev = "refs/tags/v${version}";
-    hash = "sha256-B1uU4INod2iSXIftPlDOr7mzWPY3FTpLhUuInl1Hg/M=";
+    hash = "sha256-5MK7f6/e8ZJ7azm5WX8T2+/6R3P3Y8XaN7jze2MgiJA=";
   };
 
   build-system = [ setuptools-scm ];
