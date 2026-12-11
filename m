From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.aioairzone: 1.1.3 -> 1.2.1
Date: Fri, 11 Dec 2026 15:52:13 +0000
Message-ID: <600860.patch.d41f74dac124@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/d41f74dac12410a0610c7e382156d64af347b40d
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone/compare/1.1.3...1.2.1

Changelog: https://github.com/Noltari/aioairzone/releases/tag/1.2.1
---
 pkgs/development/python-modules/aioairzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone/default.nix b/pkgs/development/python-modules/aioairzone/default.nix
index 72ada4e959f2..f31066baa4de 100644
--- a/pkgs/development/python-modules/aioairzone/default.nix
+++ b/pkgs/development/python-modules/aioairzone/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioairzone";
-  version = "1.1.3";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone";
     tag = finalAttrs.version;
-    hash = "sha256-ISEUILVPfkE3V89gwoAGMjw0Bu92ymBstbG3jRLG+I4=";
+    hash = "sha256-hGpfILQewBZgnYJbQn0rSnxHn4lMFEV6ipCh3QojhTo=";
   };
 
   build-system = [ setuptools ];
