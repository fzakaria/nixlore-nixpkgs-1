From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] Update pkgs/development/python-modules/posting/default.nix
Date: Wed, 12 Feb 2025 13:47:42 +0000
Message-ID: <381460.patch.3c196de1a5e4@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/3c196de1a5e4043e7516d0940bc39efeddd18c19
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index cbc61bed118f..8d055fcc8b28 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -75,7 +75,7 @@ in buildPythonPackage rec {
     typer
   ];
 
-  format = "pyproject";
+  pyproject = true;
   doCheck = false;
   pythonImportsCheck = ["posting"];
 
