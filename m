From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.aiohpprinter: 3.7.1 -> 3.9.0
Date: Fri, 11 Dec 2026 15:52:15 +0000
Message-ID: <600860.patch.ba460d09ffe5@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/ba460d09ffe529a24a06b754245677b770aecba0
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aiohpprinter/compare/v3.7.1...v3.9.0

Changelog: https://github.com/chemelli74/aiohpprinter/releases/tag/v3.9.0
---
 pkgs/development/python-modules/aiohpprinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohpprinter/default.nix b/pkgs/development/python-modules/aiohpprinter/default.nix
index 74ce9a838993..69e098702d3d 100644
--- a/pkgs/development/python-modules/aiohpprinter/default.nix
+++ b/pkgs/development/python-modules/aiohpprinter/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohpprinter";
-  version = "3.7.1";
+  version = "3.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chemelli74";
     repo = "aiohpprinter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w3OHqXU3qT8qfOgTj9QNrnHAIJ7r20XmCYAm2sGuPk0=";
+    hash = "sha256-Gyp52L7R04Av9qLmqC8w6gaT8SiVOhpk7bn59NCcNkg=";
   };
 
   postPatch = ''
