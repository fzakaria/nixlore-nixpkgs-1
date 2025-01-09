From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyicloud: remove future
Date: Thu, 09 Jan 2025 14:46:39 +0000
Message-ID: <372395.patch.8d734d83bcfa@nixpkgs.nixlore.dev>
In-Reply-To: <372395@nixpkgs.nixlore.dev>
References: <372395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372395/commits/8d734d83bcfac4feb94e6bebbb755f997181dbfd
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyicloud/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 3cdd75e17b61..d96937433f60 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -14,7 +14,6 @@
   tzlocal,
   pytest-mock,
   pytestCheckHook,
-  future,
 }:
 
 buildPythonPackage rec {
@@ -34,7 +33,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     certifi
     click
-    future
     keyring
     keyrings-alt
     pytz
