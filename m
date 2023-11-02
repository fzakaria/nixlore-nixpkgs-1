From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] deltachat-cursed: 0.7.2 -> 0.8.0
Date: Thu, 02 Nov 2023 13:53:59 +0000
Message-ID: <265024.patch.c70594ba755b@nixpkgs.nixlore.dev>
In-Reply-To: <265024@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024/commits/c70594ba755b6fb5b511611a8fade7d52abc04c7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbenitez/deltachat-cursed/compare/v0.7.2...v0.8.0
---
 .../instant-messengers/deltachat-cursed/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix
index f1361fea1392..b803224e0f19 100644
--- a/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix
+++ b/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix
@@ -5,13 +5,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "deltachat-cursed";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "adbenitez";
     repo = "deltachat-cursed";
     rev = "v${version}";
-    hash = "sha256-Cv2QT8GsPAcA5TTZGfNvFNwnUITSR0PmQE0QCO1nFNk=";
+    hash = "sha256-1QNhNPa6ZKn0lGQXs/cmfdSFHscwlYwFC/2DpnMoHvY=";
   };
 
   nativeBuildInputs = [
@@ -25,6 +25,8 @@ python3.pkgs.buildPythonApplication rec {
     emoji
     notify-py
     urwid-readline
+    setuptools
+    appdirs
   ];
 
   doCheck = false; # no tests implemented
