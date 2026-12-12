From: "fuma-afk" <59653552+fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nchat: add libpng for pasting images from clipboard
Date: Sat, 12 Dec 2026 13:30:02 +0000
Message-ID: <601348.patch.c2d101981392@nixpkgs.nixlore.dev>
In-Reply-To: <601348@nixpkgs.nixlore.dev>
References: <601348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601348/commits/c2d101981392d367e12f91ebbbe5cb92d452fbca
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index bc24c48cb542..ea31076ebeac 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   replaceVars,
   file, # for libmagic
+  libpng,
   ncurses,
   openssl,
   readline,
@@ -66,6 +67,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     file # for libmagic
+    libpng
     ncurses
     openssl
     readline
