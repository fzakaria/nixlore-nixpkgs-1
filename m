From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.reflex: 0.7.5 -> 0.7.6
Date: Fri, 11 Apr 2025 23:07:26 +0000
Message-ID: <398029.patch.e512a0241ed0@nixpkgs.nixlore.dev>
In-Reply-To: <398029@nixpkgs.nixlore.dev>
References: <398029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398029/commits/e512a0241ed017689989d1751340085f2caf6974
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.6
---
 pkgs/development/python-modules/reflex/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 07ed325d19ec..d3919d9b742d 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -6,6 +6,7 @@
   attrs,
   build,
   charset-normalizer,
+  ruff,
   dill,
   distro,
   fastapi,
@@ -50,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.7.5";
+  version = "0.7.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-uHlLItjONHGnuE4t2UOcVRYxcDDbRldUwHd8mPn7JfY=";
+    hash = "sha256-LwonbORSoNKi1dHmKxjI2H3G+ZtEGFSpQGwPi/2lRv4=";
   };
 
   pythonRelaxDeps = [
@@ -76,6 +77,7 @@ buildPythonPackage rec {
     alembic
     build # used in custom_components/custom_components.py
     charset-normalizer
+    ruff
     dill
     distro
     fastapi
@@ -111,6 +113,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-mock
     python-dotenv
+    ruff
     playwright
     attrs
     numpy
