From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pyicloud: update list of dependencies + fix build
Date: Wed, 08 Jan 2025 09:15:55 +0000
Message-ID: <372076.patch.fb2d9118e5cc@nixpkgs.nixlore.dev>
In-Reply-To: <372076@nixpkgs.nixlore.dev>
References: <372076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372076/commits/fb2d9118e5cc1d1b0674dbd746f5b316acc83699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyicloud/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 3cdd75e17b61..6aebdaa47f52 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -8,13 +8,10 @@
   click,
   keyring,
   keyrings-alt,
-  pytz,
   requests,
-  six,
   tzlocal,
   pytest-mock,
   pytestCheckHook,
-  future,
 }:
 
 buildPythonPackage rec {
@@ -34,12 +31,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     certifi
     click
-    future
     keyring
     keyrings-alt
-    pytz
     requests
-    six
     tzlocal
   ];
 
