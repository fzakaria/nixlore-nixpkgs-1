From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] callaudiod: remove pacman99 from meta.maintainers
Date: Fri, 23 Aug 2024 20:31:26 +0000
Message-ID: <336857.patch.f02e744de453@nixpkgs.nixlore.dev>
In-Reply-To: <336857@nixpkgs.nixlore.dev>
References: <336857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336857/commits/f02e744de4539c2c0259dfa8b65fd8d9b1d61911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active.
---
 pkgs/applications/audio/callaudiod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/callaudiod/default.nix b/pkgs/applications/audio/callaudiod/default.nix
index 51dc15f4ec54..f014756ba934 100644
--- a/pkgs/applications/audio/callaudiod/default.nix
+++ b/pkgs/applications/audio/callaudiod/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Daemon for dealing with audio routing during phone calls";
     homepage = "https://gitlab.com/mobian1/callaudiod";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ pacman99 ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
