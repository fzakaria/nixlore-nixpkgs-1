From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.radish-bdd: re-enable all tests
Date: Sat, 02 Nov 2024 16:39:58 +0000
Message-ID: <353167.patch.e4525288a666@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167/commits/e4525288a6662939abdf9871d7ab0815a55aad1c
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radish-bdd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/radish-bdd/default.nix b/pkgs/development/python-modules/radish-bdd/default.nix
index 501ef441dd45..06e41abca237 100644
--- a/pkgs/development/python-modules/radish-bdd/default.nix
+++ b/pkgs/development/python-modules/radish-bdd/default.nix
@@ -49,8 +49,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "radish" ];
 
-  disabledTests = [ "test_main_cli_calls" ];
-
   meta = with lib; {
     description = "Behaviour-Driven-Development tool for python";
     homepage = "https://radish-bdd.github.io/";
