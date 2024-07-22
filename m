From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyqt6-sip: 13.6.0 -> 13.8.0
Date: Mon, 22 Jul 2024 06:46:25 +0000
Message-ID: <329081.patch.d78ff5d116e0@nixpkgs.nixlore.dev>
In-Reply-To: <329081@nixpkgs.nixlore.dev>
References: <329081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329081/commits/d78ff5d116e0fb3ee3dc60fd3ada6f0d35b6c77b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/pyqt6-sip.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
index b7083eef900d..0bf354ce1f2a 100644
--- a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
+++ b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "pyqt6-sip";
-  version = "13.6.0";
+  version = "13.8.0";
 
   src = fetchPypi {
     pname = "PyQt6_sip";
     inherit version;
-    hash = "sha256-JIbhWIBxlD1PZle6CQltyf/9IyKtLDAEHnjqPwN7V3g=";
+    hash = "sha256-L3TPPW2cq1FSvZ9J1XCy37h1U+u1xJGav94n9bn9adQ=";
   };
 
   # There is no test code and the check phase fails with:
