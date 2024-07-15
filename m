From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] efibootmgr: add meta.mainProgram
Date: Mon, 15 Jul 2024 17:45:11 +0000
Message-ID: <327436.patch.c003cbebe391@nixpkgs.nixlore.dev>
In-Reply-To: <327436@nixpkgs.nixlore.dev>
References: <327436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327436/commits/c003cbebe391f56230e169af5a5b532850d29ecd
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index e88936cc0863..51f8391d37f7 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/rhboot/efibootmgr/releases/tag/${src.rev}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "efibootmgr";
     platforms = lib.platforms.linux;
   };
 }
