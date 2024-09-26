From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-yasg: fix dependencies
Date: Thu, 26 Sep 2024 07:53:26 +0000
Message-ID: <344597.patch.eef5938fe5ae@nixpkgs.nixlore.dev>
In-Reply-To: <344597@nixpkgs.nixlore.dev>
References: <344597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344597/commits/eef5938fe5aec9a9cf66423cc2d779a6b3b5085f
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-yasg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-yasg/default.nix b/pkgs/development/python-modules/drf-yasg/default.nix
index 1463ae7880b9..8d3f550c6a4a 100644
--- a/pkgs/development/python-modules/drf-yasg/default.nix
+++ b/pkgs/development/python-modules/drf-yasg/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   inflection,
-  ruamel-yaml,
+  pyyaml,
   setuptools-scm,
   six,
   coreapi,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     six
     inflection
-    ruamel-yaml
+    pyyaml
     coreapi
     djangorestframework
   ];
