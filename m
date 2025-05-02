From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poptracker: fix sdl2-compat compat, unbreak
Date: Fri, 02 May 2025 21:56:44 +0000
Message-ID: <403756.patch.4a62a70653d4@nixpkgs.nixlore.dev>
In-Reply-To: <403756@nixpkgs.nixlore.dev>
References: <403756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403756/commits/4a62a70653d4b9abff07e102445179f5df680f81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e3b725f9b983e422644846d4d70a40988814f62)
---
 pkgs/by-name/po/poptracker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index 8020e5da4f60..a5b06fed718e 100644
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
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     SDL2_image
+    libX11
     openssl
   ];
 
