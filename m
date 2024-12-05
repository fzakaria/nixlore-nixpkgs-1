From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.m2crypto: 0.42.0 -> 0.43.0
Date: Thu, 05 Dec 2024 07:41:41 +0000
Message-ID: <361988.patch.72ed7263b3dd@nixpkgs.nixlore.dev>
In-Reply-To: <361988@nixpkgs.nixlore.dev>
References: <361988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361988/commits/72ed7263b3dd6ce86879bb50f915b831fc83761e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/m2crypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index e9615872fdaf..4b1f3ca07aa2 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "m2crypto";
-  version = "0.42.0";
+  version = "0.43.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QrYt8sr2IxYbHWQ6cjVGTC/ioxBQSevEmKbUfcCPZLQ=";
+    hash = "sha256-bCwce7DoqnaPfKgD2n28JmbUADsmvXrfcCM6/FnYzzM=";
   };
 
   build-system = [ setuptools ];
