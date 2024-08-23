From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feedbackd: remove pacman99 from meta.maintainers
Date: Fri, 23 Aug 2024 20:31:27 +0000
Message-ID: <336857.patch.93d4e8a2bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <336857@nixpkgs.nixlore.dev>
References: <336857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336857/commits/93d4e8a2bdc7425ea54574e681af0e52c2a7a35a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active.
---
 pkgs/applications/misc/feedbackd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 256892aa0c99..040c72269b81 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Daemon to provide haptic (and later more) feedback on events";
     homepage = "https://source.puri.sm/Librem5/feedbackd";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pacman99 ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 })
