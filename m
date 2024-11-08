From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] livepeer: add bot-wxt1221 as maintainers
Date: Fri, 08 Nov 2024 04:29:33 +0000
Message-ID: <354396.patch.a22d38826740@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396/commits/a22d3882674037423ad108b499f77c123c38b33c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index c383ef140c8f..fa304d95bbfb 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -43,7 +43,10 @@ buildGoModule rec {
     description = "Official Go implementation of the Livepeer protocol";
     homepage = "https://livepeer.org";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ elitak ];
+    maintainers = with lib.maintainers; [
+      elitak
+      bot-wxt1221
+    ];
     mainProgram = "livepeer";
   };
 }
