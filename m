From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] grandperspective: add DimitarNestorov to maintainers
Date: Fri, 27 Dec 2024 18:21:15 +0000
Message-ID: <368605.patch.0bc3a8936d44@nixpkgs.nixlore.dev>
In-Reply-To: <368605@nixpkgs.nixlore.dev>
References: <368605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368605/commits/0bc3a8936d4433b16fae50f04a908aa5d107b748
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grandperspective/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grandperspective/package.nix b/pkgs/by-name/gr/grandperspective/package.nix
index 4c2e2c098926..d33d9b1a56d9 100644
--- a/pkgs/by-name/gr/grandperspective/package.nix
+++ b/pkgs/by-name/gr/grandperspective/package.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://grandperspectiv.sourceforge.net";
     license = licenses.gpl2Only;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ eliandoran ];
+    maintainers = with maintainers; [
+      eliandoran
+      DimitarNestorov
+    ];
     platforms = platforms.darwin;
   };
 
