From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.equinox: 0.11.11 -> 0.11.12
Date: Tue, 25 Feb 2025 21:29:00 +0000
Message-ID: <385099.patch.df3f043232c2@nixpkgs.nixlore.dev>
In-Reply-To: <385099@nixpkgs.nixlore.dev>
References: <385099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385099/commits/df3f043232c2e65ab780bfd52f2c0c9bc19727af
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/equinox/compare/refs/tags/v0.11.11...v0.11.12

Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.11.12
---
 pkgs/development/python-modules/equinox/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 7c48e8a67835..9082cdc78aef 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -9,11 +9,11 @@
 
   # dependencies
   jax,
-  jaxlib,
   jaxtyping,
   typing-extensions,
+  wadler-lindig,
 
-  # checks
+  # tests
   beartype,
   optax,
   pytest-xdist,
@@ -22,23 +22,23 @@
 
 buildPythonPackage rec {
   pname = "equinox";
-  version = "0.11.11";
+  version = "0.11.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "equinox";
     tag = "v${version}";
-    hash = "sha256-xCAk9qac2ZmevUMMRgBokLKuGWyrF4fGpN03li49cR8=";
+    hash = "sha256-hor2qw+aTL7yhV53E/y5DUwyDEYJA8RPRS39xxa8xcw=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     jax
-    jaxlib
     jaxtyping
     typing-extensions
+    wadler-lindig
   ];
 
   nativeCheckInputs = [
