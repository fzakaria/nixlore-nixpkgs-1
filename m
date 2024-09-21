From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyopenweathermap: 0.1.1 -> 0.2.0
Date: Sat, 21 Sep 2024 21:45:37 +0000
Message-ID: <343589.patch.4dd3943fad84@nixpkgs.nixlore.dev>
In-Reply-To: <343589@nixpkgs.nixlore.dev>
References: <343589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343589/commits/4dd3943fad84feecedbafc33105d828be4b92ee6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/freekode/pyopenweathermap/compare/refs/tags/v0.1.1...v0.2.0
---
 pkgs/development/python-modules/pyopenweathermap/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenweathermap/default.nix b/pkgs/development/python-modules/pyopenweathermap/default.nix
index 6b316dd72cc7..9e43e6d3a885 100644
--- a/pkgs/development/python-modules/pyopenweathermap/default.nix
+++ b/pkgs/development/python-modules/pyopenweathermap/default.nix
@@ -16,15 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyopenweathermap";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "freekode";
     repo = "pyopenweathermap";
-    # https://github.com/freekode/pyopenweathermap/issues/2
     rev = "refs/tags/v${version}";
-    hash = "sha256-OGalKlZP4pKKWKypjM5nVesvFAGLgvvRjMWzrEIp+VQ=";
+    hash = "sha256-4wpV04yooZfgcu60PcpmEBtCSa2oONegjz0RS9WSYL4=";
   };
 
   build-system = [ poetry-core ];
