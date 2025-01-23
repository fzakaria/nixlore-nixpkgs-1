From: "Zack" <speed2exe@live.com.sg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Thu, 23 Jan 2025 06:00:48 +0000
Message-ID: <376016.patch.89bcb97d1693@nixpkgs.nixlore.dev>
In-Reply-To: <376016@nixpkgs.nixlore.dev>
References: <376016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376016/commits/89bcb97d169399c1ae08daebd5c819a3e6d9b634
X-GitHub-Login: speed2exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appflowy/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index cd9335f1d97b..16023ecc3520 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -93,9 +93,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       name = "appflowy";
       desktopName = "AppFlowy";
       comment = finalAttrs.meta.description;
-      exec = "appflowy";
+      exec = "appflowy %U";
       icon = "appflowy";
       categories = [ "Office" ];
+      mimeTypes = [ "x-scheme-handler/appflowy-flutter" ];
     })
   ];
 
