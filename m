From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtrawldb: init at 0.1-3
Date: Mon, 10 Mar 2025 09:15:35 +0000
Message-ID: <388642.patch.a09362703482@nixpkgs.nixlore.dev>
In-Reply-To: <388642@nixpkgs.nixlore.dev>
References: <388642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388642/commits/a09362703482a6d0ef9c4d468e8c9a9466f03602
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtrawldb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtrawldb/package.nix b/pkgs/by-name/li/libtrawldb/package.nix
index 144bdd1f9301..0df9f6b65bf4 100644
--- a/pkgs/by-name/li/libtrawldb/package.nix
+++ b/pkgs/by-name/li/libtrawldb/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     meson install --destdir $out
-    ninja 
+    ninja
     mkdir -p $out/lib
     cp -r $out/usr/lib $out
     cp -r $out/nix/store/*/* $out
