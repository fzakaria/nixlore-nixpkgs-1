From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.moddb: 0.9.0 -> 0.10.0
Date: Mon, 13 Nov 2023 18:05:08 +0000
Message-ID: <267258.patch.75b4025a098d@nixpkgs.nixlore.dev>
In-Reply-To: <267258@nixpkgs.nixlore.dev>
References: <267258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267258/commits/75b4025a098df8cf7b30766d36454194868433cc
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ClementJ18/moddb/compare/v0.9.0...v0.10.0
---
 pkgs/development/python-modules/moddb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moddb/default.nix b/pkgs/development/python-modules/moddb/default.nix
index a0205d5c4676..a1faeb2f5cd5 100644
--- a/pkgs/development/python-modules/moddb/default.nix
+++ b/pkgs/development/python-modules/moddb/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "moddb";
-  version = "0.9.0";
+  version = "0.10.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ClementJ18";
     repo = "moddb";
     rev = "v${version}";
-    hash = "sha256-2t5QQAmSLOrdNCl0XdsFPdP2UF10/qq69DovqeQ1Vt8=";
+    hash = "sha256-dmrrjRy/ByWfwdpu3NrJheR+h1VBkXqK29XFIcKNPCg=";
   };
 
   nativeBuildInputs = [
