From: "Stella" <keksbg@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove `keksbg` from maintainers of `dwarfs`
Date: Fri, 26 Apr 2024 18:35:57 +0000
Message-ID: <307027.patch.88505d275ceb@nixpkgs.nixlore.dev>
In-Reply-To: <307027@nixpkgs.nixlore.dev>
References: <307027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307027/commits/88505d275cebfa6034b43ceb53c6bf249b55adfa
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/dwarfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
index abd99731de13..b2c52694d07c 100644
--- a/pkgs/tools/filesystems/dwarfs/default.nix
+++ b/pkgs/tools/filesystems/dwarfs/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     description = "A fast high compression read-only file system";
     homepage = "https://github.com/mhx/dwarfs";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ keksbg ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
