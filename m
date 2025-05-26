From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-asyncio: 0.26.0 -> 1.0.0
Date: Mon, 26 May 2025 07:01:13 +0000
Message-ID: <411031.patch.2bd027d38603@nixpkgs.nixlore.dev>
In-Reply-To: <411031@nixpkgs.nixlore.dev>
References: <411031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411031/commits/2bd027d386031b37fa541333152ce6bb58b6b92e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-asyncio/compare/refs/tags/v0.26.0...refs/tags/v1.0.0

Changelog: https://github.com/pytest-dev/pytest-asyncio/blob/v1.0.0/docs/reference/changelog.rst
---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index e6887edf85e1..70283b0491a1 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-asyncio";
-  version = "0.26.0"; # N.B.: when updating, tests bleak and aioesphomeapi tests
+  version = "1.0.0"; # N.B.: when updating, tests bleak and aioesphomeapi tests
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-asyncio";
     tag = "v${version}";
-    hash = "sha256-GEhFwwQCXwtqfSiew/sOvJYV3JREqOGD4fQONlRR/Mw=";
+    hash = "sha256-AnIBtqMig4behfAmDoLEyOk4hBI3MwCShTQUrCnmqmg=";
   };
 
   outputs = [
