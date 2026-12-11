From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.alibabacloud-gateway-pop: 0.1.7 -> 0.1.8
Date: Fri, 11 Dec 2026 15:52:03 +0000
Message-ID: <600860.patch.96110486f640@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/96110486f640453ea4a68696880c24cef53e1d50
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-pop/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
index 7dcf787b1b7b..3e1be7295522 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-pop";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_gateway_pop";
     inherit (finalAttrs) version;
-    hash = "sha256-bqhnZm7MmcTPrtu/poVAzxCtMR8oOnpuUiFCWkaT6lk=";
+    hash = "sha256-rlSrTaxY9jqo1gE8b0sHGLxF8pkwkgahrUWFHgCkeWk=";
   };
 
   build-system = [ setuptools ];
