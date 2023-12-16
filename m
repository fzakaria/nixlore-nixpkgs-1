From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caldav: test with xandikos
Date: Sat, 16 Dec 2023 03:45:23 +0000
Message-ID: <274603.patch.49c6c26a6220@nixpkgs.nixlore.dev>
In-Reply-To: <274603@nixpkgs.nixlore.dev>
References: <274603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274603/commits/49c6c26a62204cd960c67789070449f7219e8279
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 634db13ce180..97a2e3baf5b2 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -11,6 +11,7 @@
 , setuptools
 , tzlocal
 , vobject
+, xandikos
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    xandikos
   ];
 
   pythonImportsCheck = [ "caldav" ];
