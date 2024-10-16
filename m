From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.androguard: Remove unused dependencies
Date: Wed, 16 Oct 2024 00:08:05 +0000
Message-ID: <348932.patch.c53d14793179@nixpkgs.nixlore.dev>
In-Reply-To: <348932@nixpkgs.nixlore.dev>
References: <348932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348932/commits/c53d14793179d4ab7e73a22ad33928645a30d9fe
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/androguard/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index c5a4300736ee..567dce142208 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -18,8 +18,6 @@
   pytestCheckHook,
   mock,
   python-magic,
-  codecov,
-  coverage,
   qt5,
   # This is usually used as a library, and it'd be a shame to force the GUI
   # libraries to the closure if GUI is not desired.
@@ -73,8 +71,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    codecov
-    coverage
     mock
     pyperclip
     pyqt5
