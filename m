From: =?utf-8?q?Felix_B=C3=BChler?= <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.shapely_1_8: set pyproject
Date: Mon, 18 Mar 2024 21:49:04 +0000
Message-ID: <297036.patch.a28cab879f70@nixpkgs.nixlore.dev>
In-Reply-To: <297036@nixpkgs.nixlore.dev>
References: <297036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297036/commits/a28cab879f70bada7f71432ccf3b7ed0ce177e12
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 pkgs/development/python-modules/shapely/1.8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shapely/1.8.nix b/pkgs/development/python-modules/shapely/1.8.nix
index e04100f4a390..0e1c3135ab99 100644
--- a/pkgs/development/python-modules/shapely/1.8.nix
+++ b/pkgs/development/python-modules/shapely/1.8.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "shapely";
   version = "1.8.5";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
