From: "Gautier DI FOLCO" <gautier.difolco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: add meta.mainProgram
Date: Mon, 16 Sep 2024 21:05:30 +0000
Message-ID: <342398.patch.d404b22161e8@nixpkgs.nixlore.dev>
In-Reply-To: <342398@nixpkgs.nixlore.dev>
References: <342398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342398/commits/d404b22161e83f44be78a4c1c34558363ed013da
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 83154aa24906..100d4661dec4 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -304,5 +304,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ AndersonTorres alois31 ];
     platforms = lib.platforms.linux;
+    mainProgram = "vlc";
   };
 })
