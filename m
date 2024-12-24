From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fontforge: replace erictapen with philiptaron as maintainer
Date: Tue, 24 Dec 2024 05:12:09 +0000
Message-ID: <367807.patch.ec8e4b2704a5@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807/commits/ec8e4b2704a5cb490c788985768e01925f23d484
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/367807#issuecomment-2561905883
---
 pkgs/by-name/fo/fontforge/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 5ecdcee0250f..e52b1ec8c9c1 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      erictapen
+      philiptaron
       ulysseszhan
     ];
   };
