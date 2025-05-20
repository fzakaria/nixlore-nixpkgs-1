From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.otpauth: 2.2.0 -> 2.2.1
Date: Tue, 20 May 2025 03:38:41 +0000
Message-ID: <408937.patch.54d21dca43b6@nixpkgs.nixlore.dev>
In-Reply-To: <408937@nixpkgs.nixlore.dev>
References: <408937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408937/commits/54d21dca43b612947cdc22676fb87edcda8c461b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/otpauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/otpauth/default.nix b/pkgs/development/python-modules/otpauth/default.nix
index 40ac405462ae..e3d43c8e0515 100644
--- a/pkgs/development/python-modules/otpauth/default.nix
+++ b/pkgs/development/python-modules/otpauth/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "otpauth";
-  version = "2.2.0";
+  version = "2.2.1";
 
   pyproject = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ev2uZNBmT/v6/a39weyP5XGs0OcaYveSM9072giNOcI=";
+    hash = "sha256-Fpp629cV/KaH9qZtAszb78Ip+0n4pjS5WNKG+QgTTVk=";
   };
 
   build-system = [ hatchling ];
