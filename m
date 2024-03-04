From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.shapely: modernize build function configuration
Date: Mon, 04 Mar 2024 12:53:04 +0000
Message-ID: <293237.patch.391634c3434f@nixpkgs.nixlore.dev>
In-Reply-To: <293237@nixpkgs.nixlore.dev>
References: <293237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293237/commits/391634c3434fd98f708b78a9339efc6149366e86
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shapely/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index 785cacb320ae..3db9ce9e2af6 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -16,7 +16,7 @@
 buildPythonPackage rec {
   pname = "shapely";
   version = "2.0.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
