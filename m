From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-scrypt: 0.8.24 -> 0.8.27
Date: Tue, 03 Dec 2024 20:51:22 +0000
Message-ID: <361554.patch.2553f4b738d6@nixpkgs.nixlore.dev>
In-Reply-To: <361554@nixpkgs.nixlore.dev>
References: <361554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361554/commits/2553f4b738d63dede25a2a1abf14ed9f77988633
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-scrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-scrypt/default.nix b/pkgs/development/python-modules/py-scrypt/default.nix
index c0fe6b756b34..10b9ec015050 100644
--- a/pkgs/development/python-modules/py-scrypt/default.nix
+++ b/pkgs/development/python-modules/py-scrypt/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "py-scrypt";
-  version = "0.8.24";
+  version = "0.8.27";
 
   src = fetchPypi {
     pname = "scrypt";
     inherit version;
-    hash = "sha256-mP/eReSpVGHXPe1UunomhXZ5kg1Pj/Mg9vet5uKVMb0=";
+    hash = "sha256-p7Y3hI7VGMHqKzGp7Kqj9JYWWY2EQt6HBs8fAfur8Kc=";
   };
 
   buildInputs = [ openssl ];
