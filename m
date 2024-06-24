From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiofiles: 23.2.1 -> 24.1.0
Date: Mon, 24 Jun 2024 22:04:23 +0000
Message-ID: <322279.patch.d4e720fcd671@nixpkgs.nixlore.dev>
In-Reply-To: <322279@nixpkgs.nixlore.dev>
References: <322279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322279/commits/d4e720fcd671b3373703f22e22f1f3f7619badcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Tinche/aiofiles/compare/refs/tags/v23.2.1...v24.1.0
---
 pkgs/development/python-modules/aiofiles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiofiles/default.nix b/pkgs/development/python-modules/aiofiles/default.nix
index dd9e903a4369..09da7bce49b4 100644
--- a/pkgs/development/python-modules/aiofiles/default.nix
+++ b/pkgs/development/python-modules/aiofiles/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiofiles";
-  version = "23.2.1";
+  version = "24.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Tinche";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-EbRQD/AoTMWAlPOMWmD0UdFjRyjt5MUBkJtcydUCdHM=";
+    hash = "sha256-uDKDMSNbMIlAaifpEBh1+q2bdZNUia8pPb30IOIgOAE=";
   };
 
   nativeBuildInputs = [ hatchling ];
