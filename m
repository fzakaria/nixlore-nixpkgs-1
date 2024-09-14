From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-rules-cachyos: remove diniamo as a maintainer
Date: Sat, 14 Sep 2024 19:18:13 +0000
Message-ID: <341904.patch.bfa801204149@nixpkgs.nixlore.dev>
In-Reply-To: <341904@nixpkgs.nixlore.dev>
References: <341904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341904/commits/bfa801204149302a5a7f3280dedeee978777f39c
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uninterested in getting pinged for update PRs.
---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index 60ab7d12dafd..695714175c50 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -38,7 +38,6 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       artturin
-      diniamo
       johnrtitor
     ];
   };
