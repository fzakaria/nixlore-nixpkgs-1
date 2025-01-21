From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] glom: Drop gnome team from maintainers
Date: Tue, 21 Jan 2025 00:58:04 +0000
Message-ID: <375415.patch.8887dca15f48@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/8887dca15f48bb1337ee47c86645954d93b26ca1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is archived upstream.
---
 pkgs/by-name/gl/glom/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
index 6e617032bedf..a7e532ea116b 100644
--- a/pkgs/by-name/gl/glom/package.nix
+++ b/pkgs/by-name/gl/glom/package.nix
@@ -155,11 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2
     ];
     homepage = "https://gitlab.gnome.org/Archive/glom";
-    maintainers =
-      lib.teams.gnome.members
-      ++ (with lib.maintainers; [
-        bot-wxt1221
-      ]);
+    maintainers = with lib.maintainers; [
+      bot-wxt1221
+    ];
     platforms = lib.platforms.linux;
   };
 })
