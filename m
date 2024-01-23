From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] banana-cursor: add getpsyched as maintainer
Date: Tue, 23 Jan 2024 11:54:21 +0000
Message-ID: <283199.patch.46fa17c90953@nixpkgs.nixlore.dev>
In-Reply-To: <283199@nixpkgs.nixlore.dev>
References: <283199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283199/commits/46fa17c90953d4854456d8faaf992f61918d9a6b
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-cursor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/banana-cursor/package.nix b/pkgs/by-name/ba/banana-cursor/package.nix
index 8467221c8de3..c9275d43f54b 100644
--- a/pkgs/by-name/ba/banana-cursor/package.nix
+++ b/pkgs/by-name/ba/banana-cursor/package.nix
@@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "The Banana Cursor";
     homepage = "https://github.com/ful1e5/banana-cursor";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ yrd ];
+    maintainers = with maintainers; [ getpsyched yrd ];
     platforms = platforms.linux;
   };
 })
