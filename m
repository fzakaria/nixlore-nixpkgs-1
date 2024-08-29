From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.reflex: 0.5.9 -> 0.5.10
Date: Thu, 29 Aug 2024 02:32:23 +0000
Message-ID: <338084.patch.2508fc0bba93@nixpkgs.nixlore.dev>
In-Reply-To: <338084@nixpkgs.nixlore.dev>
References: <338084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338084/commits/2508fc0bba93f20f61c1984c2c14ee916fbd02a5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/refs/tags/v0.5.10
---
 pkgs/development/python-modules/reflex/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 95db77840a3c..d639a1aee56d 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -30,6 +30,7 @@
   redis,
   reflex,
   reflex-hosting-cli,
+  reflex-chakra,
   rich,
   sqlmodel,
   starlette-admin,
@@ -45,14 +46,14 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.5.9";
+  version = "0.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
-    rev = "v${version}";
-    hash = "sha256-QeEggHPilCLjUQ76AYDkqdf1iWLwCyAYTnf17RdhDq0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8nwVB5FthDbhQRO663vRTqT8KPtStbdSgEoZ75EnhmE=";
   };
 
   pythonRelaxDeps = [ "fastapi" ];
@@ -82,6 +83,7 @@ buildPythonPackage rec {
     python-socketio
     redis
     reflex-hosting-cli
+    reflex-chakra
     rich
     sqlmodel
     starlette-admin
