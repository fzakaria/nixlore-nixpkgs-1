From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.iocsearcher: 2.3-unstable-2024-03-04 -> 1.0.0
Date: Mon, 29 Jul 2024 07:41:35 +0000
Message-ID: <330813.patch.58cd3ef4bc27@nixpkgs.nixlore.dev>
In-Reply-To: <330813@nixpkgs.nixlore.dev>
References: <330813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330813/commits/58cd3ef4bc2744b8150eb318b7953e798347dbb7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malicialab/iocsearcher/compare/5f7b87761f2195eb358006f3492f0beac7ecc4b0...v1.0.0

Changelog: https://github.com/malicialab/iocsearcher/releases/tag/v1.0.0
---
 pkgs/development/python-modules/iocsearcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index 0d91a2cc765e..26d3939d1772 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.3-unstable-2024-03-04";
+  version = "1.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
