From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.boltztrap2: 24.9.4 -> 25.2.1
Date: Mon, 10 Feb 2025 11:14:32 +0000
Message-ID: <380872.patch.db525b019794@nixpkgs.nixlore.dev>
In-Reply-To: <380872@nixpkgs.nixlore.dev>
References: <380872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380872/commits/db525b0197942b5ddf8b0c66ede21952d9f36f61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boltztrap2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 9f8e737f2979..012074def420 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "boltztrap2";
-  version = "24.9.4";
+  version = "25.2.1";
 
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boltztrap2";
     inherit version;
-    hash = "sha256-BfGR7sY0E9r+RXA1fC9uy1GXC+EFV1RKOvMyvGcf+aE=";
+    hash = "sha256-vsg3VsN4sea+NFNwTk/5KiT/vwftDYRSAIflK+rwbQs=";
   };
 
   postPatch = ''
