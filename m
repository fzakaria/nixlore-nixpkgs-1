From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.libuuu: 1.5.182.post1 -> 1.5.202
Date: Wed, 16 Apr 2025 22:39:12 +0000
Message-ID: <399329.patch.19bbb8c5fe73@nixpkgs.nixlore.dev>
In-Reply-To: <399329@nixpkgs.nixlore.dev>
References: <399329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399329/commits/19bbb8c5fe736fd3c283855e4bb99f60fe56ba49
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libuuu/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
index 05396c577018..8090627199f1 100644
--- a/pkgs/development/python-modules/libuuu/default.nix
+++ b/pkgs/development/python-modules/libuuu/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "libuuu";
-  version = "1.5.182.post1";
+  version = "1.5.202";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Hf0GwhrzKQL5w+OXQ39yuG4xmbk/1HgCCdCulIORSU8=";
+    hash = "sha256-bwAFApnfu0p1qHZWcSrJmXPZTkpw9HFhbG7BnASbeBI=";
   };
 
   build-system = [
@@ -33,6 +33,10 @@ buildPythonPackage rec {
     udev
   ];
 
+  pythonRelaxDeps = [
+    "setuptools-scm"
+  ];
+
   dependencies = [
     setuptools-scm
   ];
