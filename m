From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dumpvdl2: add meta.mainProgram
Date: Mon, 28 Apr 2025 08:58:41 +0000
Message-ID: <402481.patch.f7d0c5595d16@nixpkgs.nixlore.dev>
In-Reply-To: <402481@nixpkgs.nixlore.dev>
References: <402481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402481/commits/f7d0c5595d16227a72fb6167d028f9e77e10549f
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dumpvdl2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dumpvdl2/package.nix b/pkgs/by-name/du/dumpvdl2/package.nix
index 89aa7fe72d16..06af53f19177 100644
--- a/pkgs/by-name/du/dumpvdl2/package.nix
+++ b/pkgs/by-name/du/dumpvdl2/package.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = [ lib.maintainers.mafo ];
+    mainProgram = "dumpvdl2";
   };
 })
