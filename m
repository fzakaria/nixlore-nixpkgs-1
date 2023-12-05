From: "Iuri de Silvio" <iurisilvio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove simplejson dependency from Python uritemplate
Date: Tue, 05 Dec 2023 13:04:58 +0000
Message-ID: <272256.patch.52f4f9f6f74e@nixpkgs.nixlore.dev>
In-Reply-To: <272256@nixpkgs.nixlore.dev>
References: <272256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272256/commits/52f4f9f6f74e1ae2f53b49eadf2424eeb31632b7
X-GitHub-Login: iurisilvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uritemplate/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/uritemplate/default.nix b/pkgs/development/python-modules/uritemplate/default.nix
index 363313163d6b..e0c933cd6473 100644
--- a/pkgs/development/python-modules/uritemplate/default.nix
+++ b/pkgs/development/python-modules/uritemplate/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, simplejson
 , pytestCheckHook
 , pythonOlder
 }:
@@ -18,10 +17,6 @@ buildPythonPackage rec {
     hash = "sha256-Q0bt/Fw7efaUvM1tYJmjIrvrYo2/LNhu6lWkVs5RJPA=";
   };
 
-  propagatedBuildInputs = [
-    simplejson
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
