From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pwkit: 1.2.0 -> 1.2.1
Date: Sat, 14 Sep 2024 11:10:07 +0000
Message-ID: <341803.patch.d593460eb975@nixpkgs.nixlore.dev>
In-Reply-To: <341803@nixpkgs.nixlore.dev>
References: <341803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341803/commits/d593460eb975b82d7bf25b3b86326845e6ee31e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pkgw/pwkit/releases/tag/pwkit%401.2.1
---
 pkgs/development/python-modules/pwkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwkit/default.nix b/pkgs/development/python-modules/pwkit/default.nix
index f1fe2ad54556..6a4e3de6badd 100644
--- a/pkgs/development/python-modules/pwkit/default.nix
+++ b/pkgs/development/python-modules/pwkit/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pwkit";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "pkgw";
     repo = "pwkit";
     rev = "refs/tags/pwkit@${version}";
-    hash = "sha256-bQno1SIbxAJ1TL068eshfFgAkRXFmbGu2GTbv1BRGU0=";
+    hash = "sha256-X3nQPtPrY1+HH0Cs7PrFLqMP3fUEcwXQGap1F/3Aom0=";
   };
 
   build-system = [ setuptools ];
