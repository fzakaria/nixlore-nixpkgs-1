From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dissect-fve: 4.0 -> 4.1
Date: Thu, 20 Mar 2025 15:57:46 +0000
Message-ID: <391596.patch.e19623ae78de@nixpkgs.nixlore.dev>
In-Reply-To: <391596@nixpkgs.nixlore.dev>
References: <391596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391596/commits/e19623ae78dea74a59eac7c45f856c3a0f2caa0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-fve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-fve/default.nix b/pkgs/development/python-modules/dissect-fve/default.nix
index ec1137415eda..d8ffe7bbd871 100644
--- a/pkgs/development/python-modules/dissect-fve/default.nix
+++ b/pkgs/development/python-modules/dissect-fve/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "dissect-fve";
-  version = "4.0";
+  version = "4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect.fve";
     tag = version;
-    hash = "sha256-R6ZrUofycEgJlwLE4/CXFZ2gTg+ETBPlBBC8+s5YN6M=";
+    hash = "sha256-xPjwyI134E0JWkM+S2ae9TuBGHMSrgyjooM9CGECqgg=";
   };
 
   build-system = [
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Dissect module implementing parsers for full volume encryption implementations";
     homepage = "https://github.com/fox-it/dissect.fve";
-    changelog = "https://github.com/fox-it/dissect.fve/releases/tag/${version}";
+    changelog = "https://github.com/fox-it/dissect.fve/releases/tag/${src.tag}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ fab ];
   };
