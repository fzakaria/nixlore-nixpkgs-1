From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update default.nix
Date: Sun, 24 Nov 2024 03:32:46 +0000
Message-ID: <358612.patch.28dafcc9825f@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/28dafcc9825f6eb04d01f065606f0ecdd0e58612
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/distant/default.nix b/pkgs/by-name/di/distant/default.nix
index 140dc62c68f3..d1741dfca9a5 100644
--- a/pkgs/by-name/di/distant/default.nix
+++ b/pkgs/by-name/di/distant/default.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       chipsenkbeil
       westernwontons
+      fe2-Nyxar
     ];
   };
 }
