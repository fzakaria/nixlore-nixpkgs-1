From: "Terry Garcia" <terry@terryg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplex-chat-desktop: add maintainer terryg
Date: Mon, 26 Aug 2024 04:53:51 +0000
Message-ID: <337396.patch.abd241be5232@nixpkgs.nixlore.dev>
In-Reply-To: <337396@nixpkgs.nixlore.dev>
References: <337396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337396/commits/abd241be52323f1191e4c22bf2243e50aa1f5e87
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 3e433c2d88f6..b3267c78163c 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -43,7 +43,7 @@ in appimageTools.wrapType2 {
     homepage = "https://simplex.chat";
     changelog = "https://github.com/simplex-chat/simplex-chat/releases/tag/v${version}";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ terryg yuu ];
     platforms = [ "x86_64-linux" ];
   };
 }
