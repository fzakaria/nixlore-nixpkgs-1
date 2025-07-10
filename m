From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioimmich: 0.10.1 -> 0.10.2
Date: Thu, 10 Jul 2025 12:07:39 +0000
Message-ID: <424026.patch.7f2b41791717@nixpkgs.nixlore.dev>
In-Reply-To: <424026@nixpkgs.nixlore.dev>
References: <424026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424026/commits/7f2b417917170a604e2b38efc2a4e9cbecfc61c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mib1185/aioimmich/compare/refs/tags/v0.10.1...refs/tags/v0.10.2

Changelog: https://github.com/mib1185/aioimmich/releases/tag/v0.10.2
---
 pkgs/development/python-modules/aioimmich/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioimmich/default.nix b/pkgs/development/python-modules/aioimmich/default.nix
index 00416f261e4b..2f7330e737bc 100644
--- a/pkgs/development/python-modules/aioimmich/default.nix
+++ b/pkgs/development/python-modules/aioimmich/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aioimmich";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "aioimmich";
     tag = "v${version}";
-    hash = "sha256-+8AMa4TS2yzUoieRao+i8nfxXtbaKGx9cG/lgpKl3TM=";
+    hash = "sha256-+k696FDr8LoJr90SfCNzjhwxC3776IN3kRLqdtPk/LI=";
   };
 
   postPatch = ''
