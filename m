From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] neomutt: add ethancedwards8 to maintainers
Date: Sat, 22 Feb 2025 17:18:57 +0000
Message-ID: <384297.patch.2b8f4470237e@nixpkgs.nixlore.dev>
In-Reply-To: <384297@nixpkgs.nixlore.dev>
References: <384297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384297/commits/2b8f4470237e5218ba136cde808104685a034bed
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/neomutt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index f4eba02c36b2..a82d9f9a8f5e 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -177,6 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       erikryb
       raitobezarius
+      ethancedwards8
     ];
     platforms = lib.platforms.unix;
   };
