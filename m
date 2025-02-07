From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spyder: 6.0.3 -> 6.0.4
Date: Fri, 07 Feb 2025 08:03:57 +0000
Message-ID: <380026.patch.236928dc802c@nixpkgs.nixlore.dev>
In-Reply-To: <380026@nixpkgs.nixlore.dev>
References: <380026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380026/commits/236928dc802cb5ec2c7e89d5eff24a435c32f537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spyder-ide/spyder/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/spyder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index e9a7a59d230b..3ee0694e69d4 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
 
   # nativeBuildInputs
+  pyqtwebengine,
 
   # build-system
   setuptools,
@@ -32,7 +33,6 @@
   pylint-venv,
   pyls-spyder,
   pyopengl,
-  pyqtwebengine,
   python-lsp-black,
   python-lsp-server,
   pyuca,
@@ -55,12 +55,12 @@
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "6.0.3";
+  version = "6.0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-g4cyG5OQ180K9NzPRO/yH3CY5kQDS/g+fp5qCa/YDA8=";
+    hash = "sha256-4AsaO75mAH0rRDnrHGiwwfuQS7A/0/nQ7YPot6y0y+Y=";
   };
 
   patches = [ ./dont-clear-pythonpath.patch ];
