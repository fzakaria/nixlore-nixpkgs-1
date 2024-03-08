From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.bless: 0.2.5 -> 0.2.6
Date: Fri, 08 Mar 2024 22:55:03 +0000
Message-ID: <294370.patch.eef817b55e17@nixpkgs.nixlore.dev>
In-Reply-To: <294370@nixpkgs.nixlore.dev>
References: <294370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294370/commits/eef817b55e176e0dcf00bfad1eefce766331e103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kevincar/bless/compare/refs/tags/v0.2.5...v0.2.6

Changelog: https://github.com/kevincar/bless/releases/tag/v0.2.6
---
 pkgs/development/python-modules/bless/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bless/default.nix b/pkgs/development/python-modules/bless/default.nix
index dbe92d76c73f..b82cac661087 100644
--- a/pkgs/development/python-modules/bless/default.nix
+++ b/pkgs/development/python-modules/bless/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "bless";
-  version = "0.2.5";
+  version = "0.2.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "kevincar";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-+rnMLqNfhIJASCKkIfOKpVil3S/d8BcMxnLHmdOcRIY=";
+    hash = "sha256-dAdA+d75iE6v6t4mfgvwhRsIARLW+IqCGmaMABaDlZg=";
   };
 
   propagatedBuildInputs = [
