From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyopenweathermap: 0.1.1 -> 0.2.0
Date: Fri, 27 Sep 2024 14:11:41 +0000
Message-ID: <344889.patch.4777161b3844@nixpkgs.nixlore.dev>
In-Reply-To: <344889@nixpkgs.nixlore.dev>
References: <344889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344889/commits/4777161b38446331e703f4d43859c22198112fb8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freekode/pyopenweathermap/compare/refs/tags/v0.1.1...v0.2.0
---
 pkgs/development/python-modules/pyopenweathermap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenweathermap/default.nix b/pkgs/development/python-modules/pyopenweathermap/default.nix
index 6b316dd72cc7..3c7601b8bd98 100644
--- a/pkgs/development/python-modules/pyopenweathermap/default.nix
+++ b/pkgs/development/python-modules/pyopenweathermap/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pyopenweathermap";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     repo = "pyopenweathermap";
     # https://github.com/freekode/pyopenweathermap/issues/2
     rev = "refs/tags/v${version}";
-    hash = "sha256-OGalKlZP4pKKWKypjM5nVesvFAGLgvvRjMWzrEIp+VQ=";
+    hash = "sha256-4wpV04yooZfgcu60PcpmEBtCSa2oONegjz0RS9WSYL4=";
   };
 
   build-system = [ poetry-core ];
