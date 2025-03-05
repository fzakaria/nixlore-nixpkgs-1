From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protobuf: 30.1 -> 30.2
Date: Wed, 05 Mar 2025 07:11:17 +0000
Message-ID: <387201.patch.37d2424dc280@nixpkgs.nixlore.dev>
In-Reply-To: <387201@nixpkgs.nixlore.dev>
References: <387201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387201/commits/37d2424dc280c7aa7d3de6f8a6c30b0922be4f72
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v30.1...v30.2

Changelog: https://github.com/protocolbuffers/protobuf/releases/v30.2
---
 pkgs/development/libraries/protobuf/30.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/6.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/30.nix b/pkgs/development/libraries/protobuf/30.nix
index 87ebf19ea28b..dae2a2cec6cc 100644
--- a/pkgs/development/libraries/protobuf/30.nix
+++ b/pkgs/development/libraries/protobuf/30.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "30.1";
-    hash = "sha256-t+PpWqrea8oTElIDbIPdIMFvQYlmqig2wCQ7V8nUqOI=";
+    version = "30.2";
+    hash = "sha256-kkQQQPU6wk1/UMRwEMLVIR6JB29Fm6L3OrsvaeI6VAA=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/6.nix b/pkgs/development/python-modules/protobuf/6.nix
index 3ab266779e2a..1af390907e59 100644
--- a/pkgs/development/python-modules/protobuf/6.nix
+++ b/pkgs/development/python-modules/protobuf/6.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "protobuf";
-  version = "6.30.1";
+  version = "6.30.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U1+05E0CNok9XPEmOg9wbxFgtomnq5YunaipzkBQt4A=";
+    hash = "sha256-NchZrgdtjFYFTCW1nl5ZY42GVF7W4rbvrGvgtuo7oEg=";
   };
 
   build-system = [ setuptools ];
