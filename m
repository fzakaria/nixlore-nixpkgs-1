From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.netcdf4: 1.7.1.post2 -> 1.7.2
Date: Thu, 05 Dec 2024 03:29:08 +0000
Message-ID: <361953.patch.d0bcaf2b29c3@nixpkgs.nixlore.dev>
In-Reply-To: <361953@nixpkgs.nixlore.dev>
References: <361953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361953/commits/d0bcaf2b29c304b04b236b88c4bd2ca8fd68da0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netcdf4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 056949ef2f97..821a654a405c 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "netcdf4";
-  version = "1.7.1.post2";
+  version = "1.7.2";
   pyproject = true;
 
   disabled = isPyPy || pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-N9VX42ZUiJ1wIBkr+1b51fk4lMsymX64N65YbFOP17Y=";
+    hash = "sha256-pMY3VUCxmYmJYTaUOrttRIUP9vH6fT8GMlOxrT+Lf84=";
   };
 
   postPatch = ''
