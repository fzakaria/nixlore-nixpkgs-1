From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/11]_cambalache:_0.90.2_=E2=86=92_0.90.4?=
Date: Sat, 03 Aug 2024 10:13:53 +0000
Message-ID: <331957.patch.1a3d77522d8b@nixpkgs.nixlore.dev>
In-Reply-To: <331957@nixpkgs.nixlore.dev>
References: <331957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331957/commits/1a3d77522d8b995851ca07b59ebb5d068eab0d69
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/jpu/cambalache/-/compare/0.90.2...0.90.4

buildPythonApplication appends pythonPath to buildInputs so dependency('pygobject-3.0') works here without changes.
---
 pkgs/development/tools/cambalache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/cambalache/default.nix b/pkgs/development/tools/cambalache/default.nix
index f25d7247369c..6af8672e03e3 100644
--- a/pkgs/development/tools/cambalache/default.nix
+++ b/pkgs/development/tools/cambalache/default.nix
@@ -21,7 +21,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cambalache";
-  version = "0.90.2";
+  version = "0.90.4";
 
   format = "other";
 
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "jpu";
     repo = "cambalache";
     rev = version;
-    hash = "sha256-m3rearoCFQUzdZMXY2xyKf4dgdq7G4QlUbetrIqW83U=";
+    hash = "sha256-XS6JBJuifmN2ElCGk5hITbotZ+fqEdjopL6VqmMP2y4=";
   };
 
   nativeBuildInputs = [
