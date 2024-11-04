From: "Lyle Hanson" <lyle2.0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use github page as homepage URL
Date: Mon, 04 Nov 2024 19:27:30 +0000
Message-ID: <353695.patch.207c1e9a02db@nixpkgs.nixlore.dev>
In-Reply-To: <353695@nixpkgs.nixlore.dev>
References: <353695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353695/commits/207c1e9a02dbb87ff4fd2670f6b8efa8ef2f7ea8
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple of unofficial websites (https://tuxguitar.org, https://www.tuxguitar.app), but the Github page seems like the site least likely to disappear or go out of date.
---
 pkgs/by-name/tu/tuxguitar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index acb738d8206a..e8df3929fc6f 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       TuxGuitar is a multitrack guitar tablature editor and player written
       in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
     '';
-    homepage = "https://tuxguitar.org";
+    homepage = "https://github.com/helge17/tuxguitar";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.lgpl2;
     maintainers = with lib.maintainers; [ ardumont ];
