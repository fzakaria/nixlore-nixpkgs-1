From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pop-wallpapers: add normalcea as maintainer
Date: Mon, 23 Jun 2025 01:45:50 +0000
Message-ID: <419142.patch.74a55427badc@nixpkgs.nixlore.dev>
In-Reply-To: <419142@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142/commits/74a55427badc7e0c8162b0d5a6df5bf190fd59da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-wallpapers/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index fc64a66c6ca6..350d569f99dc 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -84,7 +84,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # tony-webster-97532.jpg
       publicDomain
     ];
-    maintainers = with lib.maintainers; [ pandapip1 ];
+    maintainers = with lib.maintainers; [
+      normalcea
+      pandapip1
+    ];
     platforms = lib.platforms.all;
   };
 })
