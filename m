From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python312Packages.jupysql: 0.10.16 -> 0.10.17
Date: Sat, 18 Jan 2025 09:01:36 +0000
Message-ID: <374760.patch.2d989c047998@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/2d989c047998a0ecf2f8d9c75ba67a17c258aab7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ploomber/jupysql/compare/refs/tags/0.10.16...0.10.17

Changelog: https://github.com/ploomber/jupysql/blob/0.10.17/CHANGELOG.md
---
 pkgs/development/python-modules/jupysql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index 6c2110d5df38..4e4ca10db874 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "jupysql";
-  version = "0.10.16";
+  version = "0.10.17";
 
   pyproject = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "ploomber";
     repo = "jupysql";
     tag = version;
-    hash = "sha256-TIISiGvspRG0d/4nEyi8Tiu0y80D1Rf8puDEkGIeA08=";
+    hash = "sha256-0lrcNKDKmM3Peodc9ZzgqkzwPHPLMxxXHAj4OOKWZxA=";
   };
 
   pythonRelaxDeps = [ "sqlalchemy" ];
