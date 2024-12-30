From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sutils: correct license
Date: Mon, 30 Dec 2024 21:00:30 +0000
Message-ID: <369486.patch.0f1348fb2a3b@nixpkgs.nixlore.dev>
In-Reply-To: <369486@nixpkgs.nixlore.dev>
References: <369486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369486/commits/0f1348fb2a3bfbc8360874afea13dffdd4333a8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6520a0df212b4b9a9e8cb5ecb98c6232b058ef7f)
---
 pkgs/by-name/su/sutils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sutils/package.nix b/pkgs/by-name/su/sutils/package.nix
index 0b30a617e0e6..1ea0e1c22b16 100644
--- a/pkgs/by-name/su/sutils/package.nix
+++ b/pkgs/by-name/su/sutils/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Small command-line utilities";
     homepage = "https://github.com/baskerville/sutils";
     maintainers = [ lib.maintainers.meisternu ];
-    license = "Custom";
+    license = lib.licenses.unlicense;
     platforms = lib.platforms.linux;
   };
 }
