From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.comicon: 1.4.0 -> 1.5.0
Date: Wed, 30 Apr 2025 21:48:07 +0000
Message-ID: <403159.patch.452143572356@nixpkgs.nixlore.dev>
In-Reply-To: <403159@nixpkgs.nixlore.dev>
References: <403159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403159/commits/452143572356f52cd1c4f9cfaca13a46ffe1abad
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/comicon/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index 3f902b0128e9..068452ae4ef5 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "comicon";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "potatoeggy";
     repo = "comicon";
     tag = "v${version}";
-    hash = "sha256-jZ/ZhSFg0ZPTYI10s8Cn1s9UZRFFnuLjS96lnUFVekQ=";
+    hash = "sha256-E5Jmk/dQcEuH7kq5RL80smHUuL/Sw0F1wk4V1/4sKSQ=";
   };
 
   build-system = [
@@ -38,7 +38,9 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "lxml"
     "pillow"
+    "pypdf"
   ];
 
   doCheck = false; # test artifacts are not public
