From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.sectools: 1.3.9 -> 1.4.3
Date: Tue, 05 Mar 2024 08:37:11 +0000
Message-ID: <293444.patch.91120685f170@nixpkgs.nixlore.dev>
In-Reply-To: <293444@nixpkgs.nixlore.dev>
References: <293444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293444/commits/91120685f1705782e8350d6f3e521013fd04304b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p0dalirius/sectools/compare/refs/tags/1.3.9...1.4.3

Changelog: https://github.com/p0dalirius/sectools/releases/tag/1.4.3
---
 pkgs/development/python-modules/sectools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sectools/default.nix b/pkgs/development/python-modules/sectools/default.nix
index 2fdc27283f08..90256bd3dd5a 100644
--- a/pkgs/development/python-modules/sectools/default.nix
+++ b/pkgs/development/python-modules/sectools/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "sectools";
-  version = "1.3.9";
+  version = "1.4.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "p0dalirius";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-F9mmPSlfSSS7UDNuX9OPrqDsEpqq0bD3eROG8D9CC78=";
+    hash = "sha256-k3k1/DFmv0resnsNht/C+2Xh6qbSQmk83eN/3vtDU00=";
   };
 
   propagatedBuildInputs = [
