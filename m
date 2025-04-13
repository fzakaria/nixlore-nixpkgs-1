From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.configshell-fb: 2.0.0 -> 2.0.2
Date: Sun, 13 Apr 2025 11:16:29 +0000
Message-ID: <398330.patch.13520fc038f9@nixpkgs.nixlore.dev>
In-Reply-To: <398330@nixpkgs.nixlore.dev>
References: <398330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398330/commits/13520fc038f97239366001e59df312bdd4d3b909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configshell-fb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/configshell-fb/default.nix b/pkgs/development/python-modules/configshell-fb/default.nix
index 6fb61a2831db..f8fd938781ed 100644
--- a/pkgs/development/python-modules/configshell-fb/default.nix
+++ b/pkgs/development/python-modules/configshell-fb/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "configshell-fb";
-  version = "2.0.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "configshell-fb";
     tag = "v${version}";
-    hash = "sha256-lP3WT9ASEj6WiCrurSU/e9FhIaeoQW/n9hi1XZMnV4Q=";
+    hash = "sha256-B5VEihg97r8BsKJdk1+LGyKb64QC+u/3ftumFXYTn6s=";
   };
 
   build-system = [
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for building configuration shells";
     homepage = "https://github.com/open-iscsi/configshell-fb";
-    changelog = "https://github.com/open-iscsi/configshell-fb/releases/tag/v${version}";
+    changelog = "https://github.com/open-iscsi/configshell-fb/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
