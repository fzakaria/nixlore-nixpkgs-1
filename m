From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poptracker: fix sdl2-compat compat, unbreak
Date: Fri, 02 May 2025 17:02:55 +0000
Message-ID: <403679.patch.8e3b725f9b98@nixpkgs.nixlore.dev>
In-Reply-To: <403679@nixpkgs.nixlore.dev>
References: <403679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403679/commits/8e3b725f9b983e422644846d4d70a40988814f62
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poptracker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index f29f75853f93..2f0d884d087f 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -6,6 +6,7 @@
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  libX11,
   openssl,
   which,
   libsForQt5,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     SDL2_image
+    libX11
     openssl
   ];
 
