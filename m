From: "xenia" <xenia.agda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] run nix fmt :3
Date: Wed, 02 Jul 2025 17:42:45 +0000
Message-ID: <421863.patch.612faa88df39@nixpkgs.nixlore.dev>
In-Reply-To: <421863@nixpkgs.nixlore.dev>
References: <421863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421863/commits/612faa88df39965fe71a92127d720495c18f1a5e
X-GitHub-Login: xeniagda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 .../development/python-modules/pyvisa-py/default.nix |  5 ++++-
 pkgs/development/python-modules/pyvisa/default.nix   |  5 ++++-
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3bb00ac87d6..78e536f87368 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27367,12 +27367,6 @@
     githubId = 21125058;
     name = "xeals";
   };
-  xeniagda = {
-    name = "Xenia Agda";
-    email = "xenia.agda@gmail.com";
-    github = "xeniagda";
-    githubId = 8290983;
-  };
   xeji = {
     email = "xeji@cat3.de";
     github = "xeji";
@@ -27385,6 +27379,12 @@
     githubId = 117323435;
     name = "Andrés Pico";
   };
+  xeniagda = {
+    name = "Xenia Agda";
+    email = "xenia.agda@gmail.com";
+    github = "xeniagda";
+    githubId = 8290983;
+  };
   xfnw = {
     email = "xfnw+nixos@riseup.net";
     github = "xfnw";
diff --git a/pkgs/development/python-modules/pyvisa-py/default.nix b/pkgs/development/python-modules/pyvisa-py/default.nix
index 02794e405c8f..2690d803c298 100644
--- a/pkgs/development/python-modules/pyvisa-py/default.nix
+++ b/pkgs/development/python-modules/pyvisa-py/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/pyvisa/pyvisa-py";
     changelog = "https://github.com/pyvisa/pyvisa-py/blob/${version}/CHANGES";
     license = licenses.mit;
-    maintainers = with maintainers; [ mvnetbiz xeniagda ];
+    maintainers = with maintainers; [
+      mvnetbiz
+      xeniagda
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/pyvisa/default.nix b/pkgs/development/python-modules/pyvisa/default.nix
index 52e19c0b4def..ffd09371c3bc 100644
--- a/pkgs/development/python-modules/pyvisa/default.nix
+++ b/pkgs/development/python-modules/pyvisa/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
     description = "Python package for support of the Virtual Instrument Software Architecture (VISA)";
     homepage = "https://github.com/pyvisa/pyvisa";
     license = licenses.mit;
-    maintainers = with maintainers; [ mvnetbiz xeniagda ];
+    maintainers = with maintainers; [
+      mvnetbiz
+      xeniagda
+    ];
   };
 }
