From: =?utf-8?q?=D0=9D=D0=B8=D0=BA=D0=BE=D0=BB=D0=B0?= <NikolaMandic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove NikolaMandic from maintainers
Date: Sat, 12 Oct 2024 22:34:06 +0000
Message-ID: <348164.patch.78d0db5bc44a@nixpkgs.nixlore.dev>
In-Reply-To: <348164@nixpkgs.nixlore.dev>
References: <348164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348164/commits/78d0db5bc44a31d211e13a454521e65e44b3d984
X-GitHub-Login: NikolaMandic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove me as maintainer
---
 pkgs/development/python-modules/inflection/default.nix | 5 +----
 pkgs/development/python-modules/keras/default.nix      | 2 +-
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/inflection/default.nix b/pkgs/development/python-modules/inflection/default.nix
index effa0f2cd4e2..ed8cc71addac 100644
--- a/pkgs/development/python-modules/inflection/default.nix
+++ b/pkgs/development/python-modules/inflection/default.nix
@@ -24,10 +24,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/jpvanhal/inflection";
     description = "Port of Ruby on Rails inflector to Python";
-    maintainers = with lib.maintainers; [
-      NikolaMandic
-      ilya-kolpakov
-    ];
+    maintainers = with lib.maintainers; [ ilya-kolpakov ];
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 9ee9110ef092..bb5a0bdc2ed4 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -63,6 +63,6 @@ buildPythonPackage rec {
     homepage = "https://keras.io";
     changelog = "https://github.com/keras-team/keras/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ NikolaMandic ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
