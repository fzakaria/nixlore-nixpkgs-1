From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioautomower: 2024.9.1 -> 2024.9.2
Date: Tue, 24 Sep 2024 18:17:56 +0000
Message-ID: <344264.patch.f0e8173ed3f6@nixpkgs.nixlore.dev>
In-Reply-To: <344264@nixpkgs.nixlore.dev>
References: <344264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344264/commits/f0e8173ed3f62d07f1cceb66ba740b0bbbe99bd4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Thomas55555/aioautomower/compare/refs/tags/2024.9.1...2024.9.2

Changelog: https://github.com/Thomas55555/aioautomower/releases/tag/2024.9.2
---
 pkgs/development/python-modules/aioautomower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index c3a4ec04b50c..606f801c8c27 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aioautomower";
-  version = "2024.9.1";
+  version = "2024.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "Thomas55555";
     repo = "aioautomower";
     rev = "refs/tags/${version}";
-    hash = "sha256-MdsK+QP8YdMceTiNwhuf84KARIHCyn7/g6WKrDB6yCc=";
+    hash = "sha256-hNNbGGJp/J3zkZLF53HU8BfJQ9/A1egikRK+/NUg0Ug=";
   };
 
   postPatch = ''
