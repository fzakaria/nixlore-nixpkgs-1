From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.google-i18n-address: 3.1.0 -> 3.1.1
Date: Thu, 12 Sep 2024 08:59:25 +0000
Message-ID: <341346.patch.d193a0e148ab@nixpkgs.nixlore.dev>
In-Reply-To: <341346@nixpkgs.nixlore.dev>
References: <341346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341346/commits/d193a0e148ab622245e902a76d0ec2409ad0abcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mirumee/google-i18n-address/compare/refs/tags/3.1.0...3.1.1

Changelog: https://github.com/mirumee/google-i18n-address/releases/tag/3.1.1
---
 .../python-modules/google-i18n-address/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-i18n-address/default.nix b/pkgs/development/python-modules/google-i18n-address/default.nix
index d13183bacf35..8be43a53ba10 100644
--- a/pkgs/development/python-modules/google-i18n-address/default.nix
+++ b/pkgs/development/python-modules/google-i18n-address/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "google-i18n-address";
-  version = "3.1.0";
+  version = "3.1.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "mirumee";
     repo = "google-i18n-address";
     rev = "refs/tags/${version}";
-    hash = "sha256-dW/1wwnFDjYpym1ZaSZ7mOLpkHxsvuAHC8zBRekxWaw=";
+    hash = "sha256-7RqS/+6zInlhWydJwp4xf2uGpfmSdiSwvJugpL8Mlpk=";
   };
 
   nativeBuildInputs = [ hatchling ];
