From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.ical: 6.0.0 -> 6.1.0
Date: Mon, 06 Nov 2023 07:46:07 +0000
Message-ID: <265796.patch.bd55f251aa44@nixpkgs.nixlore.dev>
In-Reply-To: <265796@nixpkgs.nixlore.dev>
References: <265796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265796/commits/bd55f251aa44e072628df55dd7ae5137438ca69e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: allenporter/ical@refs/tags/6.0.0...6.1.0

Changelog: https://github.com/allenporter/ical/releases/tag/6.1.0
---
 pkgs/development/python-modules/ical/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 2c05111d29db..e7b9f8f8b661 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -1,7 +1,6 @@
 { lib
 , python-dateutil
 , buildPythonPackage
-, emoji
 , fetchFromGitHub
 , freezegun
 , tzdata
@@ -18,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "ical";
-  version = "6.0.0";
+  version = "6.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.10";
@@ -27,7 +26,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-8E4Db+1U32fBD+UzX2HnelI5xSuVT9pxWVZ/zJKheq4=";
+    hash = "sha256-1tf/R9CridAdNkS6/G0C1v+lZghS7WV5MVnVuBv1zvI=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +38,6 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    emoji
     python-dateutil
     tzdata
     pydantic
