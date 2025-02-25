From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyixapi: 0.2.3 -> 0.2.5
Date: Tue, 25 Feb 2025 22:55:01 +0000
Message-ID: <385115.patch.8e606cef34b2@nixpkgs.nixlore.dev>
In-Reply-To: <385115@nixpkgs.nixlore.dev>
References: <385115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385115/commits/8e606cef34b29c08b48134035598ed9b5dc6ec11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyixapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyixapi/default.nix b/pkgs/development/python-modules/pyixapi/default.nix
index faa5b4854581..7a4fdd39b5e6 100644
--- a/pkgs/development/python-modules/pyixapi/default.nix
+++ b/pkgs/development/python-modules/pyixapi/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyixapi";
-  version = "0.2.3";
+  version = "0.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "peering-manager";
     repo = "pyixapi";
     tag = version;
-    hash = "sha256-IiLjxOtyxGSaItxgEbsF8AER/j4Qe7SP9ZAEPjTiYI4=";
+    hash = "sha256-jzRdseBaNOr3Dozp15/s3ZGTcwqmCBHqdGZmP3dtdsE=";
   };
 
   pythonRelaxDeps = [ "pyjwt" ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API client library for IX-API";
     homepage = "https://github.com/peering-manager/pyixapi/";
-    changelog = "https://github.com/peering-manager/pyixapi/releases/tag/${version}";
+    changelog = "https://github.com/peering-manager/pyixapi/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = teams.wdz.members;
   };
