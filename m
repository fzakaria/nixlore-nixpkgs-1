From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.iamdata: 0.1.202612091 -> 0.1.202612111
Date: Fri, 11 Dec 2026 15:52:29 +0000
Message-ID: <600860.patch.d0c2f1c53769@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/d0c2f1c53769e88b2ffede1992bd450b6c25b210
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612091...v0.1.202612111

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612111
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e4ae727a48d5..b68c0cd16100 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612091";
+  version = "0.1.202612111";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5D6aVJbAz7RorpQpyEisf2hGhJCUrVzTh/XBxr1HjT0=";
+    hash = "sha256-kAhUjAAL2nbfGHAHH2GlDKP3yuGz3b/rl3RdA072RQs=";
   };
 
   __darwinAllowLocalNetworking = true;
