From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quadrapassel: update license
Date: Sat, 12 Dec 2026 13:03:42 +0000
Message-ID: <601334.patch.165d7e8dde0f@nixpkgs.nixlore.dev>
In-Reply-To: <601334@nixpkgs.nixlore.dev>
References: <601334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601334/commits/165d7e8dde0f07dba54ee4ff00ee94705573a47a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/quadrapassel/-/commit/67aff4885346cd21c59f317117e7f246a124129f
---
 pkgs/by-name/qu/quadrapassel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quadrapassel/package.nix b/pkgs/by-name/qu/quadrapassel/package.nix
index 486d4a4612b9..d3d415d9a3ab 100644
--- a/pkgs/by-name/qu/quadrapassel/package.nix
+++ b/pkgs/by-name/qu/quadrapassel/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "quadrapassel";
     homepage = "https://gitlab.gnome.org/GNOME/quadrapassel";
     changelog = "https://gitlab.gnome.org/GNOME/quadrapassel/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
   };
