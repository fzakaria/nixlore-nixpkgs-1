From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] eduke32: remove mikroskeem, add qubitnano to maintainers
Date: Mon, 13 May 2024 22:45:11 +0000
Message-ID: <311494.patch.435828e33ce7@nixpkgs.nixlore.dev>
In-Reply-To: <311494@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494/commits/435828e33ce7a77d542fd58ff45e4cb961acff15
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removal per request
---
 pkgs/by-name/ed/eduke32/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index afe062d3210f..673e38d05875 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -187,7 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://eduke32.com";
     license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [
-      mikroskeem
+      qubitnano
       sander
     ];
     platforms = lib.platforms.all;
