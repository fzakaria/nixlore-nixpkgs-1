From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.coredis: 4.18.0 -> 4.20.0
Date: Mon, 10 Mar 2025 23:37:17 +0000
Message-ID: <388846.patch.181fe6e83b8d@nixpkgs.nixlore.dev>
In-Reply-To: <388846@nixpkgs.nixlore.dev>
References: <388846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388846/commits/181fe6e83b8d3b4c989b29c95a6e772ffb6ef48b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 24c2bab78652..37a452dfcfdc 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "coredis";
-  version = "4.18.0";
+  version = "4.20.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "alisaifee";
     repo = pname;
     tag = version;
-    hash = "sha256-QZKE6/pkHdhpl3uBaY+tOg7FzUzzfxYzkqbEY+HhAYQ=";
+    hash = "sha256-N7RQEgpBnXa+xtthySfec1Xw3JHtGCT2ZjmOK7H5B+A=";
   };
 
   postPatch = ''
