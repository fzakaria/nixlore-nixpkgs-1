From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scikits-odes-core: 3.1.0 -> 3.1.1
Date: Fri, 24 Jan 2025 10:50:54 +0000
Message-ID: <376360.patch.3c29ea3301f8@nixpkgs.nixlore.dev>
In-Reply-To: <376360@nixpkgs.nixlore.dev>
References: <376360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376360/commits/3c29ea3301f8c2b8c2dab95e9a1d2f62ae45bc0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikits-odes-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikits-odes-core/default.nix b/pkgs/development/python-modules/scikits-odes-core/default.nix
index 2ad7ba3ff35e..12ce83ef0ff2 100644
--- a/pkgs/development/python-modules/scikits-odes-core/default.nix
+++ b/pkgs/development/python-modules/scikits-odes-core/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "scikits-odes-core";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bmcage";
     repo = "odes";
     tag = "v${version}";
-    hash = "sha256-wOdqRzj45piT9P+qA0xXBCnOZ9Xh+Waej2t51mDcilc=";
+    hash = "sha256-lqkPCVMQIVpZrkNUhYhAlFU71eUAaWwN8v66L7Rz91U=";
   };
 
   sourceRoot = "${src.name}/packages/scikits-odes-core";
