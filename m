From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emote: format with nixfmt-rfc-style
Date: Wed, 19 Jun 2024 17:02:54 +0000
Message-ID: <321075.patch.1b5d2b080174@nixpkgs.nixlore.dev>
In-Reply-To: <321075@nixpkgs.nixlore.dev>
References: <321075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321075/commits/1b5d2b080174b3a92e8f894a62c6cde5463afe6a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emote/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 10e66f1d33b3..0b9db63b4312 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -1,4 +1,12 @@
-{ lib, fetchFromGitHub, python3Packages, wrapGAppsHook3, gobject-introspection, keybinder3, xdotool }:
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  wrapGAppsHook3,
+  gobject-introspection,
+  keybinder3,
+  xdotool,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "emote";
@@ -56,7 +64,10 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "emote";
     homepage = "https://github.com/tom-james-watson/emote";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ emilytrau SuperSandro2000 ];
+    maintainers = with maintainers; [
+      emilytrau
+      SuperSandro2000
+    ];
     platforms = platforms.linux;
   };
 }
