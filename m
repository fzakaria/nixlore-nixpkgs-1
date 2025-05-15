From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: change alias zotero_7 to refer to zotero, not zotero-beta
Date: Thu, 15 May 2025 10:04:43 +0000
Message-ID: <407313.patch.bf259bc8ec0f@nixpkgs.nixlore.dev>
In-Reply-To: <407313@nixpkgs.nixlore.dev>
References: <407313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407313/commits/bf259bc8ec0fb07246b731ab44a3ef8f62e5a7c5
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zotero 7 was released last year. I was surprised to find that zotero_7 pointed to the beta.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8b53c6a3e7e..6a128c2679ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14693,7 +14693,7 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
-  zotero_7 = pkgs.zotero-beta;
+  zotero_7 = pkgs.zotero;
 
   zsteg = callPackage ../tools/security/zsteg { };
 
