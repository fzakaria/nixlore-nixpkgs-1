From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grandalf: remove future
Date: Mon, 19 May 2025 20:36:01 +0000
Message-ID: <408855.patch.267e6597bace@nixpkgs.nixlore.dev>
In-Reply-To: <408855@nixpkgs.nixlore.dev>
References: <408855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408855/commits/267e6597bace81969d8fad4a665561a41d26ca89
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grandalf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/grandalf/default.nix b/pkgs/development/python-modules/grandalf/default.nix
index c447d061e4a2..154fec79d2e5 100644
--- a/pkgs/development/python-modules/grandalf/default.nix
+++ b/pkgs/development/python-modules/grandalf/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyparsing,
-  future,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -24,7 +23,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pyparsing
-    future
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
