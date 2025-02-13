From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nexia: 2.0.9 -> 2.1.0
Date: Thu, 13 Feb 2025 10:48:41 +0000
Message-ID: <381714.patch.ad50bcfeaaf8@nixpkgs.nixlore.dev>
In-Reply-To: <381714@nixpkgs.nixlore.dev>
References: <381714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381714/commits/ad50bcfeaaf87d5a6258f7b6b3e4a2777a502953
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/nexia/compare/refs/tags/2.0.9...2.1.0

Changelog: https://github.com/bdraco/nexia/releases/tag/2.1.0
---
 pkgs/development/python-modules/nexia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexia/default.nix b/pkgs/development/python-modules/nexia/default.nix
index 8d89ee9d54a6..de973027754f 100644
--- a/pkgs/development/python-modules/nexia/default.nix
+++ b/pkgs/development/python-modules/nexia/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "nexia";
-  version = "2.0.9";
+  version = "2.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "nexia";
     tag = version;
-    hash = "sha256-HbsjMugPFptRPCwvXszD7Zfyl0P/VfQRbVDSMC+4mcg=";
+    hash = "sha256-bW3eFPs7sX3Z5ZH87orIg0HICXQiFtLqyLKFgpSCzJ0=";
   };
 
   postPatch = ''
