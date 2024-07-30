From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trrntzip: remove TheBrainScrambler as maintainer
Date: Tue, 30 Jul 2024 09:01:03 +0000
Message-ID: <331048.patch.c43190734315@nixpkgs.nixlore.dev>
In-Reply-To: <331048@nixpkgs.nixlore.dev>
References: <331048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331048/commits/c43190734315001f7d66e06e818e1286b9db7f7a
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trrntzip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trrntzip/package.nix b/pkgs/by-name/tr/trrntzip/package.nix
index baa671ce217c..633de93797ad 100644
--- a/pkgs/by-name/tr/trrntzip/package.nix
+++ b/pkgs/by-name/tr/trrntzip/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ TheBrainScrambler ];
+    maintainers = with maintainers; [ ];
   };
 })
