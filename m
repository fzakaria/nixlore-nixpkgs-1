From: "justinlime" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lsix: add maintainer justinlime
Date: Tue, 16 Jan 2024 20:48:07 +0000
Message-ID: <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
In-Reply-To: <281392@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392/commits/7de26cd22225fc9760d1b2a34f730bb6cc9e233e
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/lsix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
index b3aa5f253015..b054351bf9ab 100644
--- a/pkgs/tools/graphics/lsix/default.nix
+++ b/pkgs/tools/graphics/lsix/default.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hackerb9/lsix";
     license = licenses.gpl3Only;
     platforms = platforms.all;
-    maintainers = with maintainers; [ kidonng ];
+    maintainers = with maintainers; [ justinlime kidonng ];
     mainProgram = "lsix";
   };
 })
