From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-ocsf-models: 0.2.0 -> 0.3.1
Date: Thu, 27 Feb 2025 04:45:30 +0000
Message-ID: <385470.patch.2d6d743e2f7b@nixpkgs.nixlore.dev>
In-Reply-To: <385470@nixpkgs.nixlore.dev>
References: <385470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385470/commits/2d6d743e2f7bc35024803357d26479784c7ba5ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-ocsf-models/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-ocsf-models/default.nix b/pkgs/development/python-modules/py-ocsf-models/default.nix
index 9a1192f397d5..2af82ca3f62e 100644
--- a/pkgs/development/python-modules/py-ocsf-models/default.nix
+++ b/pkgs/development/python-modules/py-ocsf-models/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "py-ocsf-models";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "prowler-cloud";
     repo = "py-ocsf-models";
     tag = version;
-    hash = "sha256-cFtWPO78KRh7IY+ePTzXpLPbZm+EtNvuJkhZZzKKjaA=";
+    hash = "sha256-rvQdk3ZT34UY70vOXNN6Cm8c11Xh7TTU+PurMKwZHQE=";
   };
 
   pythonRelaxDeps = true;
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   meta = {
     description = "OCSF models in Python using Pydantic";
     homepage = "https://github.com/prowler-cloud/py-ocsf-models";
-    changelog = "https://github.com/prowler-cloud/py-ocsf-models/releases/tag/${version}";
+    changelog = "https://github.com/prowler-cloud/py-ocsf-models/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
