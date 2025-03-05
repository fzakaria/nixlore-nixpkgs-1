From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] protobuf: 30.0 -> 30.1
Date: Wed, 05 Mar 2025 07:11:16 +0000
Message-ID: <387201.patch.55903b9dfc9e@nixpkgs.nixlore.dev>
In-Reply-To: <387201@nixpkgs.nixlore.dev>
References: <387201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387201/commits/55903b9dfc9eb16378eddf5bab1cd3ace7a2b63b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v30.0...v30.1

Changelog: https://github.com/protocolbuffers/protobuf/releases/v30.1
---
 pkgs/development/libraries/protobuf/30.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/6.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/30.nix b/pkgs/development/libraries/protobuf/30.nix
index cf64be20cfb5..87ebf19ea28b 100644
--- a/pkgs/development/libraries/protobuf/30.nix
+++ b/pkgs/development/libraries/protobuf/30.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "30.0";
-    hash = "sha256-DJhShzuyR7svzxx7hV8INBPFfU4B/0aFCM6foPOINvo=";
+    version = "30.1";
+    hash = "sha256-t+PpWqrea8oTElIDbIPdIMFvQYlmqig2wCQ7V8nUqOI=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/6.nix b/pkgs/development/python-modules/protobuf/6.nix
index df3d8c33b6d6..3ab266779e2a 100644
--- a/pkgs/development/python-modules/protobuf/6.nix
+++ b/pkgs/development/python-modules/protobuf/6.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "protobuf";
-  version = "6.30.0";
+  version = "6.30.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hStnXSdqfQKPZg2gda8YQcdoYY92uQr3cajiwp5vWWU=";
+    hash = "sha256-U1+05E0CNok9XPEmOg9wbxFgtomnq5YunaipzkBQt4A=";
   };
 
   build-system = [ setuptools ];
