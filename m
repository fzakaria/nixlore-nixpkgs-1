From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deltachat-cursed: 0.9.0 -> 0.10.0
Date: Wed, 11 Dec 2024 18:08:11 +0000
Message-ID: <364301.patch.c76468f58e79@nixpkgs.nixlore.dev>
In-Reply-To: <364301@nixpkgs.nixlore.dev>
References: <364301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364301/commits/c76468f58e79293899c72bf697e992013d6e0ab5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbenitez/deltachat-cursed/compare/v0.9.0...v0.10.0
---
 pkgs/by-name/de/deltachat-cursed/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-cursed/package.nix b/pkgs/by-name/de/deltachat-cursed/package.nix
index a8299361d928..fef1b5fd41fa 100644
--- a/pkgs/by-name/de/deltachat-cursed/package.nix
+++ b/pkgs/by-name/de/deltachat-cursed/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "deltachat-cursed";
-  version = "0.9.0";
+  version = "0.10.0";
 
   pyproject = true;
 
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "adbenitez";
     repo = "deltachat-cursed";
     rev = "v${version}";
-    hash = "sha256-z4JKe5soR4FdIn8hugxtnxQr/9V8m8a7QRzE1liIexc=";
+    hash = "sha256-KCPIZf/8Acp9syFN1IHbf8hQrjk0yzniff+dVSSM/Ro=";
   };
 
   build-system = with python3.pythonOnBuildForHost.pkgs; [
@@ -26,9 +26,7 @@ python3.pkgs.buildPythonApplication rec {
   dependencies = with python3.pkgs; [
     appdirs
     deltachat2
-    emoji
-    notify-py
-    setuptools # for pkg_resources
+    urwid
     urwid-readline
   ];
 
