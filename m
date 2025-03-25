From: "tennysontbardwell" <tennysontaylorbardwell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqiv: include darwin in platform list
Date: Tue, 25 Mar 2025 20:31:05 +0000
Message-ID: <393197.patch.5ff2f697e074@nixpkgs.nixlore.dev>
In-Reply-To: <393197@nixpkgs.nixlore.dev>
References: <393197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393197/commits/5ff2f697e074087dddc3e96d554dd102c2a9fa71
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had no issues building this on a Mac M1. This is my personal config:

https://github.com/tennysontbardwell/public/blob/master/dotfiles/nix/.config/nix/overlay/pqiv.nix#L45
---
 pkgs/by-name/pq/pqiv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pq/pqiv/package.nix b/pkgs/by-name/pq/pqiv/package.nix
index f9d17bc2f913..ef4da7d1d6d7 100644
--- a/pkgs/by-name/pq/pqiv/package.nix
+++ b/pkgs/by-name/pq/pqiv/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.pberndt.com/Programme/Linux/pqiv";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ donovanglover ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "pqiv";
   };
 })
