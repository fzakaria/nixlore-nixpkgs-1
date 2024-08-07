From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python312Packages.pillow: 10.3.0 -> 10.4.0
Date: Wed, 07 Aug 2024 06:25:33 +0000
Message-ID: <332914.patch.26414d70afde@nixpkgs.nixlore.dev>
In-Reply-To: <332914@nixpkgs.nixlore.dev>
References: <332914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332914/commits/26414d70afde6fa0c7443b7f9c0641b47f21a9ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 87e982491fe8..b5257f5101d2 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -35,7 +35,7 @@
 import ./generic.nix (
   rec {
     pname = "pillow";
-    version = "10.3.0";
+    version = "10.4.0";
     format = "pyproject";
 
     disabled = pythonOlder "3.8";
@@ -43,7 +43,7 @@ import ./generic.nix (
     src = fetchPypi {
       pname = "pillow";
       inherit version;
-      hash = "sha256-nSRV+/RMkUhAx5PomqgtDhdjoUJToAB0NxmuWUaBSy0=";
+      hash = "sha256-Fmwc1NJDCbMNYfefSpEUt7IxPXRQkSJ3hV/139fNSgY=";
     };
 
     passthru.tests = {
