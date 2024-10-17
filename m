From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deepmerge: 1.1.1 -> 2.0
Date: Thu, 17 Oct 2024 00:05:27 +0000
Message-ID: <349168.patch.151561d31d4f@nixpkgs.nixlore.dev>
In-Reply-To: <349168@nixpkgs.nixlore.dev>
References: <349168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349168/commits/151561d31d4ffecb7a763d1850178803ac3f3a71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/toumorokoshi/deepmerge/releases/tag/v2.0
---
 pkgs/development/python-modules/deepmerge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deepmerge/default.nix b/pkgs/development/python-modules/deepmerge/default.nix
index 4dffa0322f1e..a7fb3902f4bb 100644
--- a/pkgs/development/python-modules/deepmerge/default.nix
+++ b/pkgs/development/python-modules/deepmerge/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "deepmerge";
-  version = "1.1.1";
+  version = "2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U6SJ3JRJY25ICnhDWa4qqzGRdIySBklVHI43hiLw7KQ=";
+    hash = "sha256-XD2GCB++vQTdXeA2JqBge4CamPtsy6V3C2JGb+lA/yA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
