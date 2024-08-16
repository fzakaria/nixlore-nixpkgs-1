From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.yalexs: 6.4.4 -> 8.0.2
Date: Fri, 16 Aug 2024 21:40:45 +0000
Message-ID: <335241.patch.a5b16aaafed7@nixpkgs.nixlore.dev>
In-Reply-To: <335241@nixpkgs.nixlore.dev>
References: <335241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335241/commits/a5b16aaafed723f6a0c29c7642dbcac8a2eb9d4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v6.4.4...v8.0.2

Changelog: https://github.com/bdraco/yalexs/releases/tag/v8.0.2
---
 pkgs/development/python-modules/yalexs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 4feef1dc27eb..8ae46e2e40f2 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "6.4.4";
+  version = "8.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "yalexs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vW6BMb0aaGGsXwZci5FE9VuSB/hi0pltIVH/OcL0mnw=";
+    hash = "sha256-1LTDP9j0TcK1vl914bdNR+I2K21vg4D2m5FyiucnKzo=";
   };
 
   postPatch = ''
