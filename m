From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mdbtools: Add geoffreyfrogeye as maintainer
Date: Tue, 08 Oct 2024 20:57:24 +0000
Message-ID: <347347.patch.e1533f968179@nixpkgs.nixlore.dev>
In-Reply-To: <347347@nixpkgs.nixlore.dev>
References: <347347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347347/commits/e1533f968179a4c16685ba542912f98d3efdcc93
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbtools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
index 381245fef2c7..02943d4d4091 100644
--- a/pkgs/by-name/md/mdbtools/package.nix
+++ b/pkgs/by-name/md/mdbtools/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
       gpl2Plus
       lgpl2
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
     platforms = platforms.unix;
     inherit (src.meta) homepage;
   };
