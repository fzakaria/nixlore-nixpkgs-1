From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libgda5: Unmaintain
Date: Tue, 21 Jan 2025 00:58:02 +0000
Message-ID: <375415.patch.1fb1f9a332fb@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/1fb1f9a332fb9e3d60b63fd2a0b701a8aa45a745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is dead.
---
 pkgs/development/libraries/libgda/5.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgda/5.x.nix b/pkgs/development/libraries/libgda/5.x.nix
index 6c58fd6e5c6d..0ab59573ef45 100644
--- a/pkgs/development/libraries/libgda/5.x.nix
+++ b/pkgs/development/libraries/libgda/5.x.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
       # CLI tools
       gpl2Plus
     ];
-    maintainers = lib.teams.gnome.members;
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
