From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-sonic: 1.0.1 -> 1.0.2
Date: Mon, 24 Feb 2025 06:05:12 +0000
Message-ID: <384687.patch.5281ba29d2c9@nixpkgs.nixlore.dev>
In-Reply-To: <384687@nixpkgs.nixlore.dev>
References: <384687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384687/commits/5281ba29d2c91f73f7a545c6116e0e0b31ae5f9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-sonic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-sonic/default.nix b/pkgs/development/python-modules/py-sonic/default.nix
index 5120e8a77b03..130734c12dfd 100644
--- a/pkgs/development/python-modules/py-sonic/default.nix
+++ b/pkgs/development/python-modules/py-sonic/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "py-sonic";
-  version = "1.0.1";
+  version = "1.0.2";
   format = "setuptools";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DU1T86T0jQ6ptkWdjuV70VC8MFx/rK5aQFYjbK6F2Hk=";
+    hash = "sha256-GNjF7sW/5Mtbh0atpEVFt+M8XddNfedDVmxxOpDdIW4=";
   };
 
   # package has no tests
