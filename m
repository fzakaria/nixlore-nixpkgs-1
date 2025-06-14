From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyswitchbot: 0.65.0 -> 0.66.0
Date: Sat, 14 Jun 2025 06:41:43 +0000
Message-ID: <416604.patch.b3ed810a95ab@nixpkgs.nixlore.dev>
In-Reply-To: <416604@nixpkgs.nixlore.dev>
References: <416604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416604/commits/b3ed810a95ab4ea2302ae201f27ffe3dcc5fdd19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pySwitchbot/compare/refs/tags/0.65.0...refs/tags/0.66.0

Changelog: https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.66.0
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 826f4ca27c5e..2e67aed77963 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.65.0";
+  version = "0.66.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
     tag = version;
-    hash = "sha256-PxTkX0e3idwKR+3b5u6/71QN0YeJdmNmZx1vscAtfik=";
+    hash = "sha256-TlIbMToCy/xeaZoDcvaaz/NrsYu3ixY6+7ktJDGySMY=";
   };
 
   build-system = [ setuptools ];
