From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keypunch: add gnome circle team to maintainers
Date: Wed, 02 Apr 2025 04:55:13 +0000
Message-ID: <395376.patch.57f72d3f7898@nixpkgs.nixlore.dev>
In-Reply-To: <395376@nixpkgs.nixlore.dev>
References: <395376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395376/commits/57f72d3f7898810445fb5d94daca4a62b2b0627c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/Teams/Circle/-/commit/820f48ff4f8fb649cdecc25af24f5624be0d21f9
---
 pkgs/by-name/ke/keypunch/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
index f87e343aa4e4..a386ee380ecb 100644
--- a/pkgs/by-name/ke/keypunch/package.nix
+++ b/pkgs/by-name/ke/keypunch/package.nix
@@ -63,10 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bragefuglseth/keypunch";
     license = lib.licenses.gpl3Plus;
     mainProgram = "keypunch";
-    maintainers = with lib.maintainers; [
-      tomasajt
-      getchoo
-    ];
+    maintainers =
+      with lib.maintainers;
+      [
+        tomasajt
+        getchoo
+      ]
+      ++ lib.teams.gnome-circle.members;
     platforms = lib.platforms.linux;
   };
 })
