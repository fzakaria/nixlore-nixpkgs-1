From: "Samuel Varga" <sam@varga.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cow: 0.3 -> 0.4
Date: Sat, 12 Dec 2026 18:55:19 +0000
Message-ID: <601472.patch.238a712ac998@nixpkgs.nixlore.dev>
In-Reply-To: <601472@nixpkgs.nixlore.dev>
References: <601472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601472/commits/238a712ac998e53709077c748a0b19338903cdfe
X-GitHub-Login: vargasd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/cow-wm/cow/releases/tag/0.4
---
 pkgs/by-name/co/cow/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cow/package.nix b/pkgs/by-name/co/cow/package.nix
index 748d4deaa473..699c3746acaa 100644
--- a/pkgs/by-name/co/cow/package.nix
+++ b/pkgs/by-name/co/cow/package.nix
@@ -8,6 +8,7 @@
   libbsd,
   libevent,
   libxkbcommon,
+  libxml2,
   meson,
   ncurses,
   ninja,
@@ -23,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cow";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromCodeberg {
     owner = "cow-wm";
     repo = "cow";
     tag = finalAttrs.version;
-    hash = "sha256-TbnsCsBHJDsMkuOLPlesYzrY3pHd9qh/ZXQsszSJgxE=";
+    hash = "sha256-SMAfFZJh4h2IxWgcYmhn+l4FTSWTKKCQ5QasVUMd5Bg=";
   };
 
   strictDeps = true;
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbsd
     libevent
     libxkbcommon
+    libxml2
     ncurses
     pango
     pixman
