From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python312Packages.osc-placement: 4.5.0 -> 4.6.0
Date: Wed, 30 Apr 2025 22:40:01 +0000
Message-ID: <403165.patch.0f3cb90931e8@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/0f3cb90931e8f518add3997558ab3ecc401c095d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/osc-placement/compare/refs/tags/4.5.0...refs/tags/4.6.0
---
 pkgs/development/python-modules/osc-placement/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osc-placement/default.nix b/pkgs/development/python-modules/osc-placement/default.nix
index 2a6e26775918..61de387850b9 100644
--- a/pkgs/development/python-modules/osc-placement/default.nix
+++ b/pkgs/development/python-modules/osc-placement/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "osc-placement";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "openstack";
     repo = "osc-placement";
     tag = version;
-    hash = "sha256-PUwyYOg1dymlnnTr6TnxS42ISmbS00YfOdkL+5MbYFI=";
+    hash = "sha256-8D/8WRUZnVTCXL/I+KmIGKtnfyjM7evux808+XY3ciw=";
   };
 
   env.PBR_VERSION = version;
