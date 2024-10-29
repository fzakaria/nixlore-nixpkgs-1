From: "Mel" <einebeere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ycmd: replace maintainer siriobalmelli with mel
Date: Tue, 29 Oct 2024 22:51:42 +0000
Message-ID: <352222.patch.852e6fd7234e@nixpkgs.nixlore.dev>
In-Reply-To: <352222@nixpkgs.nixlore.dev>
References: <352222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352222/commits/852e6fd7234e819d8a914c1e76027bc10b0a43f9
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mel <einebeere@gmail.com>
---
 pkgs/by-name/yc/ycmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
index 92262a993b27..1484fd64239c 100644
--- a/pkgs/by-name/yc/ycmd/package.nix
+++ b/pkgs/by-name/yc/ycmd/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation {
     mainProgram = "ycmd";
     homepage = "https://github.com/ycm-core/ycmd";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ rasendubi lnl7 siriobalmelli ];
+    maintainers = with maintainers; [ rasendubi lnl7 mel ];
     platforms = platforms.all;
   };
 }
