From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sasmodels: 1.0.8 -> 1.0.9
Date: Thu, 27 Feb 2025 03:34:45 +0000
Message-ID: <385462.patch.aa7140442baa@nixpkgs.nixlore.dev>
In-Reply-To: <385462@nixpkgs.nixlore.dev>
References: <385462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385462/commits/aa7140442baa7eaaf0bee5fd65e85d476011b94f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sasmodels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index 80f3509009f3..15bed29c2ea7 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "sasmodels";
-  version = "1.0.8";
+  version = "1.0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "SasView";
     repo = "sasmodels";
     tag = "v${version}";
-    hash = "sha256-fa6/13z11AuTRItZOEmTbjpU1aT6Ur7evi6UvVvXQck=";
+    hash = "sha256-eD0YTQYR64tKwG7VxmQkHV2ZACs24hx/sS4me7qTcu4=";
   };
 
   build-system = [ setuptools ];
