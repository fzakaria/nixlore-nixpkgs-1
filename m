From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python312Packages.aioruckus: 0.42 -> 0.42
Date: Sun, 05 Jan 2025 16:52:58 +0000
Message-ID: <371183.patch.fa9aee5c78c5@nixpkgs.nixlore.dev>
In-Reply-To: <371183@nixpkgs.nixlore.dev>
References: <371183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371183/commits/fa9aee5c78c5285a2346d0dcca7888d6bdd710c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ms264556/aioruckus/compare/refs/tags/v0.42...v0.42
(cherry picked from commit c855128e2c38e17671a531ac8db499924ea2fcf8)
---
 pkgs/development/python-modules/aioruckus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index e38c13e78269..554c38b3f210 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioruckus";
-  version = "0.41";
+  version = "0.42";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "ms264556";
     repo = "aioruckus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-acu0EWP/k0qyylPtM8IBxhJhhQhXpbG2NheYpD8RTG8=";
+    hash = "sha256-UfyB3qGEDOQ39YA1AueCBXeoJhGH+XDCLZSFA+kpT2k=";
   };
 
   build-system = [ setuptools ];
@@ -50,6 +50,8 @@ buildPythonPackage rec {
     "test_current_active_clients"
     "test_mesh_info"
     "test_system_info"
+    # Network access to Ruckus Cloud API
+    "test_r1_connect_no_webserver_error"
   ];
 
   meta = with lib; {
