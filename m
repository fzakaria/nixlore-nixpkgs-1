From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] quickgui: remove useless zenity
Date: Sun, 08 Dec 2024 23:48:05 +0000
Message-ID: <363407.patch.68936e5e6fdd@nixpkgs.nixlore.dev>
In-Reply-To: <363407@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407/commits/68936e5e6fdd44d0cf20028dd8c5b2fb8b956d68
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickgui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 3bd968a1cb12..7a39f648cacf 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -5,7 +5,6 @@
   lib,
   flutter,
   quickemu,
-  zenity,
 }:
 flutter.buildFlutterApplication rec {
   pname = "quickgui";
@@ -26,7 +25,6 @@ flutter.buildFlutterApplication rec {
   extraWrapProgramArgs = "--prefix PATH : ${
     lib.makeBinPath [
       quickemu
-      zenity
     ]
   }";
 
