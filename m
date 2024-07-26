From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fava: 1.27.3 -> 1.28
Date: Fri, 26 Jul 2024 00:54:55 +0000
Message-ID: <330043.patch.3b0431e14d89@nixpkgs.nixlore.dev>
In-Reply-To: <330043@nixpkgs.nixlore.dev>
References: <330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330043/commits/3b0431e14d8915ae056b16a8f267ece8efc55c28
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index d00600bbea59..0e0fba19f064 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -2,12 +2,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fava";
-  version = "1.27.3";
+  version = "1.28";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GsnXZaazEiOhyjbIinHRD1fdoqlAp3d5csrmtydxmGM=";
+    hash = "sha256-sWHVkR0/0VMGzH5OMxOCK4usf7G0odzMtr82ESRQhrk=";
   };
 
   nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];
@@ -25,6 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     ply
     simplejson
     werkzeug
+    watchfiles
   ];
 
   nativeCheckInputs = with python3.pkgs; [
