From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python312Packages.gotailwind: 0.2.3 -> 0.2.4
Date: Wed, 02 Oct 2024 14:48:51 +0000
Message-ID: <345945.patch.f1c1933acb01@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/f1c1933acb012269d15a9f5eb273b1a871ca2284
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-gotailwind/compare/refs/tags/v0.2.3...v0.2.4

Changelog: https://github.com/frenck/python-gotailwind/releases/tag/v$version
---
 pkgs/development/python-modules/gotailwind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gotailwind/default.nix b/pkgs/development/python-modules/gotailwind/default.nix
index a3a640841d4a..bc77ffb251d1 100644
--- a/pkgs/development/python-modules/gotailwind/default.nix
+++ b/pkgs/development/python-modules/gotailwind/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "gotailwind";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-gotailwind";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FRFcFn5aRg+H9M6ZwEfLO1Dwcybvs0ODQv2ruCG+4v0=";
+    hash = "sha256-g4wYjMJXSm7cjb5Zck1O0A+ETfqMTmiI8In26mcGhNw=";
   };
 
   postPatch = ''
