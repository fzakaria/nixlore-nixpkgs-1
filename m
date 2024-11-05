From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lunatask: adopt
Date: Tue, 05 Nov 2024 10:41:28 +0000
Message-ID: <353792.patch.82cfe011c4af@nixpkgs.nixlore.dev>
In-Reply-To: <353792@nixpkgs.nixlore.dev>
References: <353792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353792/commits/82cfe011c4aff66538c60aac5648ff05ab7bdd31
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/353792#issuecomment-2456863125
---
 pkgs/by-name/lu/lunatask/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 6955e3b33633..92277537961a 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -40,7 +40,7 @@ appimageTools.wrapType2 {
     changelog = "https://lunatask.app/releases/${version}";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ henkery ];
+    maintainers = with lib.maintainers; [ zi3m5f ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "lunatask";
   };
