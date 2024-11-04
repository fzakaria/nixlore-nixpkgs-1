From: "Lyle Hanson" <lyle2.0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update homepage URL
Date: Mon, 04 Nov 2024 19:27:29 +0000
Message-ID: <353695.patch.7faf1a7f0548@nixpkgs.nixlore.dev>
In-Reply-To: <353695@nixpkgs.nixlore.dev>
References: <353695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353695/commits/7faf1a7f0548b270cde1bc7a63a1c719d44e27cb
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old one redirects to spam pages.
---
 pkgs/by-name/tu/tuxguitar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index d3399471a75a..acb738d8206a 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       TuxGuitar is a multitrack guitar tablature editor and player written
       in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
     '';
-    homepage = "http://www.tuxguitar.com.ar/";
+    homepage = "https://tuxguitar.org";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.lgpl2;
     maintainers = with lib.maintainers; [ ardumont ];
