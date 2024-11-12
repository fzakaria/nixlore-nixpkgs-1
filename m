From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gqlgenc: rename maintainter
Date: Tue, 12 Nov 2024 11:09:46 +0000
Message-ID: <355397.patch.4f8a51ed0360@nixpkgs.nixlore.dev>
In-Reply-To: <355397@nixpkgs.nixlore.dev>
References: <355397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355397/commits/4f8a51ed0360ac1180f7cf9881e477912b1e8791
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgenc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gq/gqlgenc/package.nix b/pkgs/by-name/gq/gqlgenc/package.nix
index e737adb02656..d06916abca1b 100644
--- a/pkgs/by-name/gq/gqlgenc/package.nix
+++ b/pkgs/by-name/gq/gqlgenc/package.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     mainProgram = "gqlgenc";
     homepage = "https://github.com/Yamashou/gqlgenc";
     license = licenses.mit;
-    maintainers = with maintainers; [ milran ];
+    maintainers = with maintainers; [ wattmto ];
   };
 }
