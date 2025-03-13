From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyqt5-sip: 12.15.0 -> 12.16.1
Date: Thu, 13 Mar 2025 16:06:34 +0000
Message-ID: <389540.patch.be7dc7d213cb@nixpkgs.nixlore.dev>
In-Reply-To: <389540@nixpkgs.nixlore.dev>
References: <389540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389540/commits/be7dc7d213cba45ff12613fab4faa5e8f3dd1271
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, change `fetchPypi.pname` to lowercase to fix package download
(see: https://github.com/NixOS/nixpkgs/issues/369009).
---
 pkgs/development/python-modules/pyqt/sip.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
index 4a4ceebf66a6..44d859526556 100644
--- a/pkgs/development/python-modules/pyqt/sip.nix
+++ b/pkgs/development/python-modules/pyqt/sip.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pyqt5-sip";
-  version = "12.15.0";
+  version = "12.16.1";
 
   src = fetchPypi {
-    pname = "PyQt5_sip";
+    pname = "pyqt5_sip";
     inherit version;
-    hash = "sha256-0j/fzzY7XO3Z05+KnFcQ59UoBPWwiljpHGOLNur8twI=";
+    hash = "sha256-jIMfi2GYEaMjadcjOfqlCuU6lj9f36TXH4RcY+lnMSU=";
   };
 
   # There is no test code and the check phase fails with:
