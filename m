From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optree: Minor reformat
Date: Wed, 07 Aug 2024 17:38:03 +0000
Message-ID: <333045.patch.9be6c1ef5a57@nixpkgs.nixlore.dev>
In-Reply-To: <333045@nixpkgs.nixlore.dev>
References: <333045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333045/commits/9be6c1ef5a57112003f2292ea4ee596e8b0ebac7
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optree/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/optree/default.nix b/pkgs/development/python-modules/optree/default.nix
index 7e54d04ff3a2..c1f9085e5bea 100644
--- a/pkgs/development/python-modules/optree/default.nix
+++ b/pkgs/development/python-modules/optree/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "metaopt";
-    repo = pname;
+    repo = "optree";
     rev = "refs/tags/v${version}";
     hash = "sha256-4GvB9Z7qnEjsUSl+x5wd8czV80F50MwJdlNdylUU0zY=";
   };
@@ -44,11 +44,11 @@ buildPythonPackage rec {
   ];
   pythonImportsCheck = [ "optree" ];
 
-  meta = with lib; {
-    homepage = "https://github.com/metaopt/optree";
-    changelog = "https://github.com/metaopt/optree/releases/tag/v${version}";
+  meta = {
     description = "Optimized PyTree Utilities";
-    maintainers = with maintainers; [ pandapip1 ];
-    license = licenses.asl20;
+    homepage = "https://github.com/metaopt/optree";
+    changelog = "https://github.com/metaopt/optree/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pandapip1 ];
   };
 }
