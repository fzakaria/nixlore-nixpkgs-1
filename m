From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.radish-bdd: remove unused dependencies
Date: Sat, 02 Nov 2024 16:39:57 +0000
Message-ID: <353167.patch.7e4796059987@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167/commits/7e479605998792ca339e82947b4a3e9b328a6e8b
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radish-bdd/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/radish-bdd/default.nix b/pkgs/development/python-modules/radish-bdd/default.nix
index 37661847952b..501ef441dd45 100644
--- a/pkgs/development/python-modules/radish-bdd/default.nix
+++ b/pkgs/development/python-modules/radish-bdd/default.nix
@@ -1,13 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  click,
   colorful,
   docopt,
   fetchFromGitHub,
   freezegun,
   humanize,
-  lark,
   lxml,
   parse-type,
   pysingleton,
@@ -33,11 +31,9 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    click
     colorful
     docopt
     humanize
-    lark
     lxml
     parse-type
     pysingleton
