From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.motionblinds: 0.6.26 -> 0.6.27
Date: Sun, 18 May 2025 07:16:53 +0000
Message-ID: <408270.patch.29630f61be55@nixpkgs.nixlore.dev>
In-Reply-To: <408270@nixpkgs.nixlore.dev>
References: <408270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408270/commits/29630f61be5589653da9636e6d4fb1cc2c6ab2f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/motion-blinds/compare/refs/tags/0.6.26...refs/tags/0.6.27

Changelog: https://github.com/starkillerOG/motion-blinds/releases/tag/0.6.27
---
 pkgs/development/python-modules/motionblinds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/motionblinds/default.nix b/pkgs/development/python-modules/motionblinds/default.nix
index e3ca9c43d471..5c18fd22c195 100644
--- a/pkgs/development/python-modules/motionblinds/default.nix
+++ b/pkgs/development/python-modules/motionblinds/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "motionblinds";
-  version = "0.6.26";
+  version = "0.6.27";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "starkillerOG";
     repo = "motion-blinds";
     tag = version;
-    hash = "sha256-ZcDzuETPeYBQ2HdQUq3KRHRQxdaFrhQ4ipED5TL4XZY=";
+    hash = "sha256-kvCvgSoiyDCDmEG8goM3hYXpvb5CO7nqz0/CKPBlZ2g=";
   };
 
   build-system = [ setuptools ];
