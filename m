From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.fabric: add pynacl as dependency
Date: Sun, 20 Oct 2024 17:07:20 +0000
Message-ID: <350059.patch.56c76466803f@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059/commits/56c76466803f25734a8bff5eac4456e9ffd128b3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 001abb7883a8..5a7530c12c7c 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -7,6 +7,7 @@
   invoke,
   mock,
   paramiko,
+  pynacl,
   pytestCheckHook,
   pytest-relaxed,
 }:
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     paramiko
     cryptography
     decorator
+    pynacl
   ];
 
   nativeCheckInputs = [
