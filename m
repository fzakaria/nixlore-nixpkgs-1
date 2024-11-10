From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csv2md: 1.3.0 -> 1.4.0
Date: Sun, 10 Nov 2024 05:32:43 +0000
Message-ID: <354923.patch.bee714a585f5@nixpkgs.nixlore.dev>
In-Reply-To: <354923@nixpkgs.nixlore.dev>
References: <354923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354923/commits/bee714a585f5c9c3bdc2852418008c9a911de95a
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csv2md/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
index 43d3c816aa95..a8d62dd33fcf 100644
--- a/pkgs/development/python-modules/csv2md/default.nix
+++ b/pkgs/development/python-modules/csv2md/default.nix
@@ -5,14 +5,14 @@
 
 buildPythonPackage rec {
   pname = "csv2md";
-  version = "1.3.0";
+  version = "1.4.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "lzakharov";
     repo = "csv2md";
     rev = "v${version}";
-    hash = "sha256-INwZRbyJmyDd5SV7PBdqUc/3FO91upTgaxBfP/Giaw4=";
+    hash = "sha256-CzURejGIxsD7IBSbAYXz0kj5oX47e+uN13fqd56CM1A=";
   };
 
   pythonImportsCheck = [ "csv2md" ];
