From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bitstring: 4.3.0 -> 4.3.1
Date: Sat, 22 Mar 2025 18:46:46 +0000
Message-ID: <392173.patch.15b9207670ba@nixpkgs.nixlore.dev>
In-Reply-To: <392173@nixpkgs.nixlore.dev>
References: <392173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392173/commits/15b9207670ba69f2d3f8673a46923333679480bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
index 3f750ea48eca..d5035321e359 100644
--- a/pkgs/development/python-modules/bitstring/default.nix
+++ b/pkgs/development/python-modules/bitstring/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "bitstring";
-  version = "4.3.0";
+  version = "4.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "scott-griffiths";
     repo = pname;
     tag = "bitstring-${version}";
-    hash = "sha256-0AaOVjroVb/maFBaB55ahwWyRHHnofja4pgSgjQMsT8=";
+    hash = "sha256-ZABAd42h+BqcpKTFV5PxcBN3F8FKV6Qw3rhP13eX57k=";
   };
 
   pythonRelaxDeps = [ "bitarray" ];
