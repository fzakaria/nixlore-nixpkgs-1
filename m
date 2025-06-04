From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nessclient: 1.1.2 -> 1.2.0
Date: Wed, 04 Jun 2025 22:48:26 +0000
Message-ID: <414084.patch.6234476b8fe6@nixpkgs.nixlore.dev>
In-Reply-To: <414084@nixpkgs.nixlore.dev>
References: <414084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414084/commits/6234476b8fe68913052af51ec9708552c79fb24b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nickw444/nessclient/releases/tag/1.2.0
---
 pkgs/development/python-modules/nessclient/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nessclient/default.nix b/pkgs/development/python-modules/nessclient/default.nix
index fb182877ed64..5e00564cfc45 100644
--- a/pkgs/development/python-modules/nessclient/default.nix
+++ b/pkgs/development/python-modules/nessclient/default.nix
@@ -4,7 +4,7 @@
   click,
   fetchFromGitHub,
   justbackoff,
-  pyserial-asyncio,
+  pyserial-asyncio-fast,
   pythonOlder,
   pytest-asyncio,
   pytestCheckHook,
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "nessclient";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "nickw444";
     repo = "nessclient";
     tag = version;
-    hash = "sha256-STDEIY7D02MlH+R6uLAKl6ghSQjhG1OEQWj71DrZP30=";
+    hash = "sha256-AKZwKEwICuwKyCjIFxx4Zb2r9EriC0+3evBsBE9Btak=";
   };
 
   postPatch = ''
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     justbackoff
-    pyserial-asyncio
+    pyserial-asyncio-fast
   ];
 
   optional-dependencies = {
