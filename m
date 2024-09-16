From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fiona: 1.10.0 -> 1.10.1
Date: Mon, 16 Sep 2024 21:26:36 +0000
Message-ID: <342404.patch.617a425a5a8b@nixpkgs.nixlore.dev>
In-Reply-To: <342404@nixpkgs.nixlore.dev>
References: <342404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342404/commits/617a425a5a8b6977c2cedd27a1e19d307aaec4cf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Toblerity/Fiona/compare/refs/tags/1.10.0...1.10.1

Changelog: https://github.com/Toblerity/Fiona/blob/refs/tags/1.10.1/CHANGES.txt
---
 pkgs/development/python-modules/fiona/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fiona/default.nix b/pkgs/development/python-modules/fiona/default.nix
index 49076c4e5b4b..eabd53ac5555 100644
--- a/pkgs/development/python-modules/fiona/default.nix
+++ b/pkgs/development/python-modules/fiona/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "fiona";
-  version = "1.10.0";
+  version = "1.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Toblerity";
     repo = "Fiona";
     rev = "refs/tags/${version}";
-    hash = "sha256-0Jiyq9x9YLDN1a1LBlCK2ac6kLZ5X2rOPusUQH5OPrQ=";
+    hash = "sha256-5NN6PBh+6HS9OCc9eC2TcBvkcwtI4DV8qXnz4tlaMXc=";
   };
 
   build-system = [
