From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.craft-application: unpin pygit2
Date: Mon, 19 Aug 2024 20:24:12 +0000
Message-ID: <335906.patch.4bed78b1f2f5@nixpkgs.nixlore.dev>
In-Reply-To: <335906@nixpkgs.nixlore.dev>
References: <335906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335906/commits/4bed78b1f2f56408fe45759c6bdc0e12953fc52f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/craft-application/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
index 7f986dd9fd1f..04c488586c9e 100644
--- a/pkgs/development/python-modules/craft-application/default.nix
+++ b/pkgs/development/python-modules/craft-application/default.nix
@@ -45,7 +45,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
-  pythonRelaxDeps = [ "requests" ];
+  pythonRelaxDeps = [
+    "pygit2"
+    "requests"
+  ];
 
   dependencies = [
     craft-archives
