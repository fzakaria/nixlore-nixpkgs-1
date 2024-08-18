From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi: 0.112.0 -> 0.112.1
Date: Sun, 18 Aug 2024 08:46:43 +0000
Message-ID: <335549.patch.9d9af0d7bb38@nixpkgs.nixlore.dev>
In-Reply-To: <335549@nixpkgs.nixlore.dev>
References: <335549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335549/commits/9d9af0d7bb38e30f99de0f009978226e294b2b81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tiangolo/fastapi/compare/refs/tags/0.112.0...0.112.1

Changelog: https://github.com/tiangolo/fastapi/releases/tag/0.112.1
---
 pkgs/development/python-modules/fastapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index f4e5b5cb513f..11a08634de56 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage rec {
   pname = "fastapi";
-  version = "0.112.0";
+  version = "0.112.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -48,7 +48,7 @@ buildPythonPackage rec {
     owner = "tiangolo";
     repo = "fastapi";
     rev = "refs/tags/${version}";
-    hash = "sha256-M09yte0BGC5w3AZSwDUr9qKUrotqVklO8mwyms9B95Y=";
+    hash = "sha256-79WFBu3um1/OFI4Yf4Eav1mvyFXmJbqEg0P5WhjqVBM=";
   };
 
   build-system = [ pdm-backend ];
