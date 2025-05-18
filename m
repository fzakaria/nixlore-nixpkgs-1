From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pex: 2.33.1 -> 2.38.1
Date: Sun, 18 May 2025 08:09:49 +0000
Message-ID: <408285.patch.8e315d8849e2@nixpkgs.nixlore.dev>
In-Reply-To: <408285@nixpkgs.nixlore.dev>
References: <408285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408285/commits/8e315d8849e282af6c857d149ef60fa82adc59df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pantsbuild/pex/releases/tag/v2.38.1
---
 pkgs/development/python-modules/pex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index 201d7b26f023..85829bedd2c1 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -36,12 +36,12 @@ let
 in
 buildPythonPackage rec {
   pname = "pex";
-  version = "2.33.1";
+  version = "2.38.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kHTvgXe51TencKDkFQAAdyPXuJLBNpJ0NIy1KB8p5JQ=";
+    hash = "sha256-ejd9JWmDutYpwR+KPiS90Y3XKyyOwRAMpCEN013VMdI=";
   };
 
   preBuild = ''
