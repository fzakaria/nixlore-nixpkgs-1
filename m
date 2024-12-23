From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-didl-lite: 1.4.0 -> 1.4.1
Date: Mon, 23 Dec 2024 02:10:45 +0000
Message-ID: <367523.patch.785632005e51@nixpkgs.nixlore.dev>
In-Reply-To: <367523@nixpkgs.nixlore.dev>
References: <367523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367523/commits/785632005e51c3d8189b3cc3cd0d99701163cf97
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/StevenLooman/python-didl-lite/blob/1.4.1/CHANGES.rst
---
 pkgs/development/python-modules/python-didl-lite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-didl-lite/default.nix b/pkgs/development/python-modules/python-didl-lite/default.nix
index 05746ccfadf5..f2266419d74c 100644
--- a/pkgs/development/python-modules/python-didl-lite/default.nix
+++ b/pkgs/development/python-modules/python-didl-lite/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "python-didl-lite";
-  version = "1.4.0";
+  version = "1.4.1";
   pyroject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "StevenLooman";
     repo = "python-didl-lite";
     rev = "refs/tags/${version}";
-    hash = "sha256-A+G97T/udyL/yRqykq1sEGDEI6ZwtDBc5xUNFiJp0UQ=";
+    hash = "sha256-YSP24GiSngwwvpwfOoKkm/i0qCtpryjcshxZCskf5BM=";
   };
 
   nativeBuildInputs = [ setuptools ];
