From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipyvuetify: 1.11.0 -> 1.11.1
Date: Tue, 11 Mar 2025 15:23:28 +0000
Message-ID: <389003.patch.08354798e094@nixpkgs.nixlore.dev>
In-Reply-To: <389003@nixpkgs.nixlore.dev>
References: <389003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389003/commits/08354798e094de5d5136605306571dfc1ce8ee6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipyvuetify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipyvuetify/default.nix b/pkgs/development/python-modules/ipyvuetify/default.nix
index 3a8be8dd2a0d..bab4a43bdfd6 100644
--- a/pkgs/development/python-modules/ipyvuetify/default.nix
+++ b/pkgs/development/python-modules/ipyvuetify/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "ipyvuetify";
-  version = "1.11.0";
+  version = "1.11.1";
   pyproject = true;
 
   # GitHub version tries to run npm (Node JS)
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j3LUVLNaioVa4ul9RkRApt4oH8CFrObQLipDcfW7fkQ=";
+    hash = "sha256-voAD6ZrUL2Vjx3jMYECEhPtdffsXlSuU2wWu3S8NoYs=";
   };
 
   # drop pynpm which tries to install node_modules
