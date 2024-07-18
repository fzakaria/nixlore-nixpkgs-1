From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pycardano: 0.10.0 -> 0.11.1
Date: Thu, 18 Jul 2024 08:37:54 +0000
Message-ID: <328118.patch.2e57a18f0331@nixpkgs.nixlore.dev>
In-Reply-To: <328118@nixpkgs.nixlore.dev>
References: <328118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328118/commits/2e57a18f03311bea59078f486c5f862d03c271b0
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycardano/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
index cc1f79c9b2c5..973b84f4c035 100644
--- a/pkgs/development/python-modules/pycardano/default.nix
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -7,6 +7,7 @@
   cachetools,
   cbor2,
   cose,
+  docker,
   ecpy,
   frozendict,
   frozenlist,
@@ -33,7 +34,7 @@ let
 in
 buildPythonPackage rec {
   pname = "pycardano";
-  version = "0.10.0";
+  version = "0.11.1";
 
   format = "pyproject";
 
@@ -41,15 +42,15 @@ buildPythonPackage rec {
     owner = "Python-Cardano";
     repo = "pycardano";
     rev = "v${version}";
-    hash = "sha256-LP/W8IC2del476fGFq10VMWwMrbAoCCcZOngA8unBM0=";
+    hash = "sha256-OWm6ztt3s3DUbxDZqpvwTO6XwdY/57AI6Bc6x6kxH7k=";
   };
 
-
   propagatedBuildInputs = [
     blockfrost-python
     cachetools
     cbor2
     cose_0_9_dev8
+    docker
     ecpy
     frozendict
     frozenlist
