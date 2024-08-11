From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/93] gtkhtml: Unmaintain
Date: Sun, 11 Aug 2024 14:15:02 +0000
Message-ID: <333917.patch.369e2d976d86@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/369e2d976d862491dbe525744b1c9c5ad4660d55
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is dead and probably insecure.
---
 pkgs/by-name/gt/gtkhtml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtkhtml/package.nix b/pkgs/by-name/gt/gtkhtml/package.nix
index 9fc4c38790e3..0820e69d85a9 100644
--- a/pkgs/by-name/gt/gtkhtml/package.nix
+++ b/pkgs/by-name/gt/gtkhtml/package.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     platforms = platforms.linux;
-    maintainers = teams.gnome.members;
+    maintainers = [ ];
   };
 }
