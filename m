From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.lacuscore: 1.9.3 -> 1.9.4
Date: Tue, 21 May 2024 19:34:50 +0000
Message-ID: <313469.patch.b9e9ca26c49c@nixpkgs.nixlore.dev>
In-Reply-To: <313469@nixpkgs.nixlore.dev>
References: <313469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313469/commits/b9e9ca26c49c9dd968bf30bffdc72349ff5545cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/LacusCore/compare/refs/tags/v1.9.3...v1.9.4

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.9.4
---
 pkgs/development/python-modules/lacuscore/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index d03376184bba..626a95ba9333 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "lacuscore";
-  version = "1.9.3";
+  version = "1.9.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,11 +25,12 @@ buildPythonPackage rec {
     owner = "ail-project";
     repo = "LacusCore";
     rev = "refs/tags/v${version}";
-    hash = "sha256-jfbDg74vHwOFvbOETPSaApFCpzw9Khu8PgGpsoAwSGc=";
+    hash = "sha256-wjkU9rZvR7fySeNvMizLYL3JwsfhicdtezWeuwMCHgM=";
   };
 
   pythonRelaxDeps = [
     "redis"
+    "requests"
   ];
 
   nativeBuildInputs = [
