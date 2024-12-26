From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mkdocs-awesome-pages-plugin: 2.9.3 -> 2.10.1
Date: Thu, 26 Dec 2024 00:47:17 +0000
Message-ID: <368228.patch.220d39fe0a80@nixpkgs.nixlore.dev>
In-Reply-To: <368228@nixpkgs.nixlore.dev>
References: <368228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368228/commits/220d39fe0a80ae93287b5de1c68ff5e85c2a8f06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-awesome-pages-plugin/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix b/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
index d2d5ccb84b7b..4f8844ee2cd9 100644
--- a/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-awesome-pages-plugin/default.nix
@@ -14,7 +14,7 @@
 }:
 buildPythonPackage rec {
   pname = "mkdocs-awesome-pages-plugin";
-  version = "2.9.3";
+  version = "2.10.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lukasgeiter";
     repo = "mkdocs-awesome-pages-plugin";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-jDPoMAJ20n9bQu11CRNvKLQthRUh3+jR6t+fM3+vGzY=";
+    tag = "v${version}";
+    hash = "sha256-p/oG2SvGZrRbIS2yhW3M1+t+OO0przeNsFUtqObNDUA=";
   };
 
   propagatedBuildInputs = [
