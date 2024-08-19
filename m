From: "Jan Christoph Ebersbach" <jceb@e-jc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xautocfg: Add main program
Date: Mon, 19 Aug 2024 05:27:57 +0000
Message-ID: <335733.patch.b22410ce3490@nixpkgs.nixlore.dev>
In-Reply-To: <335733@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733/commits/b22410ce3490fa727b5ed286280c79146d2ed066
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/xa/xautocfg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index 320dbb19821b..d2f67dd7202f 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Automatic keyboard repeat rate configuration for new keyboards";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jceb ];
+    mainProgram = "xautocfg";
   };
 })
