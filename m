From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/77] haskellPackages: Format configuration-ghcjs-9.x.nix
Date: Sun, 14 Jul 2024 22:52:35 +0000
Message-ID: <327219.patch.97dc5d6809b5@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219/commits/97dc5d6809b590f6fce2e4e0d77ec5bde9b370fb
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index aeeb55cde946..1f5a62549b78 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -23,5 +23,5 @@ with haskellLib;
 
   reflex-dom = super.reflex-dom.override (drv: {
     jsaddle-webkit2gtk = null;
-  }) ;
+  });
 })
