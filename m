From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.textual-dev: add maintainer gepbird
Date: Tue, 11 Feb 2025 00:42:31 +0000
Message-ID: <381030.patch.22b069a1c7fb@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030/commits/22b069a1c7fb22f12a5fa1d192f7108dacdd92b3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-dev/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
index a3e8787a5bb7..418a9e623703 100644
--- a/pkgs/development/python-modules/textual-dev/default.nix
+++ b/pkgs/development/python-modules/textual-dev/default.nix
@@ -42,12 +42,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "textual_dev" ];
 
-  meta = with lib; {
+  meta = {
     description = "Development tools for Textual";
     homepage = "https://github.com/Textualize/textual-dev";
     changelog = "https://github.com/Textualize/textual-dev/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yannip ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gepbird
+      yannip
+    ];
     mainProgram = "textual";
   };
 }
