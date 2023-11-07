From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] i2p: change maintainer to linsui
Date: Tue, 07 Nov 2023 17:57:11 +0000
Message-ID: <266109.patch.d16233cc9237@nixpkgs.nixlore.dev>
In-Reply-To: <266109@nixpkgs.nixlore.dev>
References: <266109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266109/commits/d16233cc92371b1797e4509b97b9ef43be0790f6
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/i2p/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index 5ab401af7fac..88d3041ffd65 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       publicDomain
     ];
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
-    maintainers = with maintainers; [ joelmo ];
+    maintainers = with maintainers; [ linsui ];
     mainProgram = "i2prouter-plain";
   };
 })
