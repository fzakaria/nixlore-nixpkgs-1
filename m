From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mill-local: 0.3.0 -> 0.4.0
Date: Sat, 01 Mar 2025 09:50:07 +0000
Message-ID: <386030.patch.d725127674b1@nixpkgs.nixlore.dev>
In-Reply-To: <386030@nixpkgs.nixlore.dev>
References: <386030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386030/commits/d725127674b1b8e03befb1d6409d2c58913e719c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyMillLocal/compare/refs/tags/0.3.0...0.4.0

Changelog: https://github.com/Danielhiversen/pyMillLocal/releases/tag/0.4.0
---
 pkgs/development/python-modules/mill-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mill-local/default.nix b/pkgs/development/python-modules/mill-local/default.nix
index 6954e6311aaf..e10f27161c3a 100644
--- a/pkgs/development/python-modules/mill-local/default.nix
+++ b/pkgs/development/python-modules/mill-local/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "mill-local";
-  version = "0.3.0";
+  version = "0.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pyMillLocal";
     tag = version;
-    hash = "sha256-kFBzasS7/5AM/ZW5z1ncZ9Xwuy/bh2LTVXPxNTLQnV0=";
+    hash = "sha256-WPL9vPK625gs3IO2XMFRCD+J6dQSxmEqg6FsX+2RLNk=";
   };
 
   propagatedBuildInputs = [
