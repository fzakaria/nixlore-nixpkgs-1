From: "Terry Garcia" <terry@terryg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplex-chat-desktop: remove maintainer yuu
Date: Tue, 22 Oct 2024 02:28:22 +0000
Message-ID: <350392.patch.0085dc94de44@nixpkgs.nixlore.dev>
In-Reply-To: <350392@nixpkgs.nixlore.dev>
References: <350392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350392/commits/0085dc94de4464ab8917ab11e0280b2014c4a8c2
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 971cd06e2d3b..4c9c443ee8d6 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -43,7 +43,7 @@ in appimageTools.wrapType2 {
     homepage = "https://simplex.chat";
     changelog = "https://github.com/simplex-chat/simplex-chat/releases/tag/v${version}";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ terryg yuu ];
+    maintainers = with maintainers; [ terryg ];
     platforms = [ "x86_64-linux" ];
   };
 }
