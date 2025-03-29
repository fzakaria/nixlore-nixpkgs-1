From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.browserforge: 1.1.0 -> 1.2.3
Date: Sat, 29 Mar 2025 11:36:02 +0000
Message-ID: <394289.patch.2eab22d6642a@nixpkgs.nixlore.dev>
In-Reply-To: <394289@nixpkgs.nixlore.dev>
References: <394289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394289/commits/2eab22d6642af5e1a6d765621317dcc234f6e633
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/daijro/browserforge/compare/refs/tags/v1.1.0...v1.2.3
---
 pkgs/development/python-modules/browserforge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/browserforge/default.nix b/pkgs/development/python-modules/browserforge/default.nix
index a9c9b50ac338..3afbfa6f88f4 100644
--- a/pkgs/development/python-modules/browserforge/default.nix
+++ b/pkgs/development/python-modules/browserforge/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "browserforge";
-  version = "1.1.0";
+  version = "1.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "daijro";
     repo = "browserforge";
     tag = "v${version}";
-    hash = "sha256-+uBKVugPScr0gggYaxAdelLKKrmXGY6rWTwhFqBMTcA=";
+    hash = "sha256-D5GlUZ4KT6kqPQVcpli8T++xoXl1YUVGZu8rePJQ44A=";
   };
 
   build-system = [ poetry-core ];
