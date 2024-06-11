From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] efibootmgr: adopt
Date: Tue, 11 Jun 2024 23:19:12 +0000
Message-ID: <319159.patch.9ecc8fd7ed8d@nixpkgs.nixlore.dev>
In-Reply-To: <319159@nixpkgs.nixlore.dev>
References: <319159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319159/commits/9ecc8fd7ed8df773e08edffedb078e2a97eecfed
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index 7939ace6f62b..183ef06c9e4b 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     description = "Linux user-space application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager";
     homepage = "https://github.com/rhboot/efibootmgr";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ getchoo ];
     platforms = platforms.linux;
   };
 }
