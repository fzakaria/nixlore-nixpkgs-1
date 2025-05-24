From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-swiftclient/default.nix
Date: Sat, 24 May 2025 06:43:13 +0000
Message-ID: <410419.patch.13fac0acc121@nixpkgs.nixlore.dev>
In-Reply-To: <410419@nixpkgs.nixlore.dev>
References: <410419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410419/commits/13fac0acc1216ad1dba8c49f2adfb36895868266
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-swiftclient/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index 0cdcc3567a8a..5cc99ec94d37 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "4.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "python_swiftclient";
     inherit version;
