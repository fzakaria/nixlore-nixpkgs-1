From: "Jan Christoph Ebersbach" <jceb@e-jc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xauthcfg: add platforms
Date: Mon, 19 Aug 2024 05:27:59 +0000
Message-ID: <335733.patch.5aeb48131e9a@nixpkgs.nixlore.dev>
In-Reply-To: <335733@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733/commits/5aeb48131e9af6e22786eb295e0b0017fe731f5d
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/xa/xautocfg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index aa1d460ab939..3267374cb50b 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jceb ];
     mainProgram = "xautocfg";
+    platforms = lib.platforms.linux;
   };
 })
