From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywatchman: 3.0.0 -> 4.0.1
Date: Sun, 14 Jun 2026 11:45:02 +0000
Message-ID: <531630.patch.a24f5a1e1eb3@nixpkgs.nixlore.dev>
In-Reply-To: <531630@nixpkgs.nixlore.dev>
References: <531630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531630/commits/a24f5a1e1eb37573cb89865ff18783869f40d6b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywatchman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywatchman/default.nix b/pkgs/development/python-modules/pywatchman/default.nix
index 173fbe4c82c3..95501294a3fa 100644
--- a/pkgs/development/python-modules/pywatchman/default.nix
+++ b/pkgs/development/python-modules/pywatchman/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pywatchman";
-  version = "3.0.0";
+  version = "4.0.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-79MqFzkaWHIRjFUEHacaIJYORrpLc0QMJO+sKH7qkR4=";
+    hash = "sha256-9hC1uBya9ohjxZXHGoijeJBXCX+fuI1k1ARWjmWje8M=";
   };
 
   postPatch = ''
