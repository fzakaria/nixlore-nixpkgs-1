From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.bizkaibus: 0.1.4 -> 0.2.0
Date: Mon, 06 Jan 2025 22:35:33 +0000
Message-ID: <371588.patch.c2299a75dd63@nixpkgs.nixlore.dev>
In-Reply-To: <371588@nixpkgs.nixlore.dev>
References: <371588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371588/commits/c2299a75dd6328237bf02191fc5daa6df4068a3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UgaitzEtxebarria/BizkaibusRTPI/compare/0.1.4...0.2.0
---
 pkgs/development/python-modules/bizkaibus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bizkaibus/default.nix b/pkgs/development/python-modules/bizkaibus/default.nix
index ba078194af8f..b067a7f2bd9a 100644
--- a/pkgs/development/python-modules/bizkaibus/default.nix
+++ b/pkgs/development/python-modules/bizkaibus/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "bizkaibus";
-  version = "0.1.4";
+  version = "0.2.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "UgaitzEtxebarria";
     repo = "BizkaibusRTPI";
     rev = version;
-    sha256 = "1v7k9fclndb4x9npzhzj68kbrc3lb3wr6cwal2x46ib207593ckr";
+    sha256 = "sha256-TM02pSSOELRGSwsKc5C+34W94K6mnS0C69aijsPqSWs=";
   };
 
   propagatedBuildInputs = [ requests ];
