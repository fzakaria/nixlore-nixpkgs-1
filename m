From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pynecil: 4.0.1 -> 4.1.0
Date: Thu, 06 Mar 2025 10:25:17 +0000
Message-ID: <387558.patch.f0cae6b54313@nixpkgs.nixlore.dev>
In-Reply-To: <387558@nixpkgs.nixlore.dev>
References: <387558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387558/commits/f0cae6b5431354b69545b575b5c6e7c7cb895729
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pynecil/compare/refs/tags/v4.0.1...v4.1.0

Changelog: https://github.com/tr4nt0r/pynecil/releases/tag/v4.1.0
---
 pkgs/development/python-modules/pynecil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index 728bb8be848f..ecd6eca1d88b 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pynecil";
-  version = "4.0.1";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pynecil";
     tag = "v${version}";
-    hash = "sha256-mIMtmhnBctymjXlp47YEyW4RXqUU8+YDR/vG/oYSmQI=";
+    hash = "sha256-zgiOdVdc74m+DNg6Phn5L0F/u1jF4OOvGAyvMZzzhAU=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
