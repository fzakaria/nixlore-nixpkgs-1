From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-scim2-server: 0.1.2 -> 0.1.3
Date: Fri, 09 May 2025 00:45:30 +0000
Message-ID: <405426.patch.7f3e67c658d6@nixpkgs.nixlore.dev>
In-Reply-To: <405426@nixpkgs.nixlore.dev>
References: <405426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405426/commits/7f3e67c658d6ee06724a0733a35b4f0bb5342b3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-scim2-server/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-scim2-server/default.nix b/pkgs/development/python-modules/pytest-scim2-server/default.nix
index 17a6d8592c2d..cf591738c47d 100644
--- a/pkgs/development/python-modules/pytest-scim2-server/default.nix
+++ b/pkgs/development/python-modules/pytest-scim2-server/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-scim2-server";
-  version = "0.1.2";
+  version = "0.1.3";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "pytest_scim2_server";
     inherit version;
-    hash = "sha256-uWWFqkloTkvtIfpBNy93fa+c+b/FATjwytLKRde4bHg=";
+    hash = "sha256-iZrKKUfbqAAhugSNhqiCy6mVBoXxa0yruiQzHg0pIDY=";
   };
 
   build-system = [ hatchling ];
