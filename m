From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.zc-buildout: 3.0.1 -> 3.3
Date: Mon, 30 Dec 2024 16:39:54 +0000
Message-ID: <369447.patch.77da7694cc77@nixpkgs.nixlore.dev>
In-Reply-To: <369447@nixpkgs.nixlore.dev>
References: <369447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369447/commits/77da7694cc7758e980037b67022d8bb25216355d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/buildout/buildout/compare/3.0.1...3.3
---
 pkgs/development/python-modules/buildout/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/buildout/default.nix b/pkgs/development/python-modules/buildout/default.nix
index a653318ffe6f..b2197c501758 100644
--- a/pkgs/development/python-modules/buildout/default.nix
+++ b/pkgs/development/python-modules/buildout/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "zc-buildout";
-  version = "3.0.1";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "buildout";
     repo = "buildout";
-    rev = version;
-    sha256 = "J/ymUCFhl7EviHMEYSUCTky0ULRT8aL4gNCGxrbqJi0=";
+    tag = version;
+    hash = "sha256-o/iMCc8Jf+jNCHu3OnbCxD+oukoH/b7SUsdm6traO7k=";
   };
 
   propagatedBuildInputs = [
