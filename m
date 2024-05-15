From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alt-tab-macos: add maintainer donteatoreo
Date: Wed, 15 May 2024 20:48:17 +0000
Message-ID: <312038.patch.13929eb1a6a1@nixpkgs.nixlore.dev>
In-Reply-To: <312038@nixpkgs.nixlore.dev>
References: <312038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312038/commits/13929eb1a6a1a48dd84171249bb7aee004a1a149
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-tab-macos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 84cc705dd5b9..047f61597dea 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       emilytrau
       Enzime
+      donteatoreo
     ];
     platforms = platforms.darwin;
   };
