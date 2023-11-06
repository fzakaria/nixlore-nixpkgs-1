From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.ical: 5.1.1 -> 6.0.0
Date: Mon, 06 Nov 2023 07:46:06 +0000
Message-ID: <265796.patch.e2759fff498a@nixpkgs.nixlore.dev>
In-Reply-To: <265796@nixpkgs.nixlore.dev>
References: <265796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265796/commits/e2759fff498a630709659bb2e0507f4034538358
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/refs/tags/5.1.1...6.0.0

Changelog: https://github.com/allenporter/ical/releases/tag/6.0.0
---
 pkgs/development/python-modules/ical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 8da513c5b787..2c05111d29db 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "ical";
-  version = "5.1.1";
+  version = "6.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.10";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-ewKQzjtVgx9c6h67epgFNhY4MjR7kFNCr4EKZ+UF2xA=";
+    hash = "sha256-8E4Db+1U32fBD+UzX2HnelI5xSuVT9pxWVZ/zJKheq4=";
   };
 
   nativeBuildInputs = [
