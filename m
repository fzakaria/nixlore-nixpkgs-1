From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.openstacksdk: 4.3.0 -> 4.4.0
Date: Fri, 28 Feb 2025 13:33:49 +0000
Message-ID: <385799.patch.b803de6e930b@nixpkgs.nixlore.dev>
In-Reply-To: <385799@nixpkgs.nixlore.dev>
References: <385799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385799/commits/b803de6e930bcdf4d25591194fb040a348eae36d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openstacksdk/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index cd29b4b03639..97c829362e26 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -14,7 +14,6 @@
   os-service-types,
   pbr,
   psutil,
-  pythonOlder,
   pyyaml,
   requestsexceptions,
   setuptools,
@@ -23,11 +22,9 @@
 
 buildPythonPackage rec {
   pname = "openstacksdk";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   outputs = [
     "out"
     "man"
@@ -35,7 +32,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6NIRsSqBqedjca5O3cqXVh6h/bUEefB3QAz0Ry0q2Jw=";
+    hash = "sha256-FXQ3Vj1k8/b+7BeW+9hVLVYnczJGF3jE2+dtGCj9MeA=";
   };
 
   postPatch = ''
