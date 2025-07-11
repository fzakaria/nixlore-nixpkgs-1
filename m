From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt6-sip: 13.8.0 -> 13.10.2
Date: Fri, 11 Jul 2025 20:51:09 +0000
Message-ID: <424421.patch.6c7298d549dc@nixpkgs.nixlore.dev>
In-Reply-To: <424421@nixpkgs.nixlore.dev>
References: <424421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424421/commits/6c7298d549dc62151f669a8eebeab1250731e08b
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/pyqt6-sip.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
index 6dd6a350ffea..48ce7df0fd9a 100644
--- a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
+++ b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "pyqt6-sip";
-  version = "13.8.0";
+  version = "13.10.2";
   format = "setuptools";
 
   src = fetchPypi {
-    pname = "PyQt6_sip";
+    pname = "pyqt6_sip";
     inherit version;
-    hash = "sha256-L3TPPW2cq1FSvZ9J1XCy37h1U+u1xJGav94n9bn9adQ=";
+    hash = "sha256-RkrRVr9SZQDOa9BcrHqCKAr2MJl02BZzm0qaYnFW+v4=";
   };
 
   # There is no test code and the check phase fails with:
