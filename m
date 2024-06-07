From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.es-client: 8.13.5 -> 8.13.5
Date: Fri, 07 Jun 2024 07:18:37 +0000
Message-ID: <317946.patch.1d9fd7310be7@nixpkgs.nixlore.dev>
In-Reply-To: <317946@nixpkgs.nixlore.dev>
References: <317946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317946/commits/1d9fd7310be7ef875715f0e549cd3799a02ae4cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/untergeek/es_client/compare/refs/tags/v8.13.5...v8.13.5

Changelog: https://github.com/untergeek/es_client/releases/tag/v8.13.5
---
 pkgs/development/python-modules/es-client/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index 0875f1bfd2ff..55ff88d1c10c 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "es-client";
-  version = "8.13.3";
+  version = "8.13.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "untergeek";
     repo = "es_client";
     rev = "refs/tags/v${version}";
-    hash = "sha256-aJ7BDS/0qi7NsFQBRxkMYXbOLhH0P/IRKhJHysowcvk=";
+    hash = "sha256-M/LxLYXJ+I+78iDo+mrZkJzrJ9VgdkZPRHaP7qbsQPI=";
   };
 
   pythonRelaxDeps = true;
@@ -67,6 +67,7 @@ buildPythonPackage rec {
     "test_basic_operation"
     "test_basic_operation"
     "test_client_info"
+    "test_exit_if_not_master"
     "test_logging_options_ecs"
     "test_logging_options_json"
     "test_multiple_hosts_raises"
