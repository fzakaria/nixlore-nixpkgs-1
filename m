From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fabric: fix build, add pynacl to inputs
Date: Mon, 14 Oct 2024 15:19:03 +0000
Message-ID: <348552.patch.e4e082bdbcc4@nixpkgs.nixlore.dev>
In-Reply-To: <348552@nixpkgs.nixlore.dev>
References: <348552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348552/commits/e4e082bdbcc40c06f08635a9ed2c174b04e70652
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index 001abb7883a8..8bc38403404d 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -9,6 +9,7 @@
   paramiko,
   pytestCheckHook,
   pytest-relaxed,
+  pynacl,
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     paramiko
     cryptography
     decorator
+    pynacl
   ];
 
   nativeCheckInputs = [
