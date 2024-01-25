From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.ed25519-blake2b: 1.4 -> 1.4.1
Date: Thu, 25 Jan 2024 21:03:16 +0000
Message-ID: <283855.patch.e6b1cb3cd0e4@nixpkgs.nixlore.dev>
In-Reply-To: <283855@nixpkgs.nixlore.dev>
References: <283855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283855/commits/e6b1cb3cd0e442da35b6d44b7658bd75fbbb44d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Matoking/python-ed25519-blake2b/releases/tag/1.4.1
---
 pkgs/development/python-modules/ed25519-blake2b/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ed25519-blake2b/default.nix b/pkgs/development/python-modules/ed25519-blake2b/default.nix
index 40bb7e0082c0..2783662ad2cf 100644
--- a/pkgs/development/python-modules/ed25519-blake2b/default.nix
+++ b/pkgs/development/python-modules/ed25519-blake2b/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ed25519-blake2b";
-  version = "1.4";
+  version = "1.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0aHLkDLsMHzpW0HGGUQP1NP87MGPIkA1zH1tx6fY70A=";
+    hash = "sha256-cx6fk80awaZGSVdfNRmpn/4LseTPe/X18L5ROjnfc2M=";
   };
 
   nativeBuildInputs = [
