From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: remove unused libsigcxx-a
Date: Tue, 17 Dec 2024 19:17:50 +0000
Message-ID: <365971.patch.a30ad45fb31a@nixpkgs.nixlore.dev>
In-Reply-To: <365971@nixpkgs.nixlore.dev>
References: <365971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365971/commits/a30ad45fb31a3bfd90f2b368b53bce9cf9007c90
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtorrent/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 5afa2ced4c56..66c431dbfd79 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -8,7 +8,6 @@
   fetchFromGitHub,
   fetchpatch,
   installShellFiles,
-  libsigcxx,
   libtool,
   libtorrent,
   ncurses,
@@ -49,7 +48,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cppunit
     curl
-    libsigcxx
     libtool
     libtorrent
     ncurses
