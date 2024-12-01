From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helvum: remove unused clang from build closure
Date: Sun, 01 Dec 2024 09:04:35 +0000
Message-ID: <360711.patch.9312eba0833e@nixpkgs.nixlore.dev>
In-Reply-To: <360711@nixpkgs.nixlore.dev>
References: <360711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360711/commits/9312eba0833e7beb2fe7ab718684a358309ac282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helvum/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/he/helvum/package.nix b/pkgs/by-name/he/helvum/package.nix
index 6e8aec5bd948..f75db713f3d8 100644
--- a/pkgs/by-name/he/helvum/package.nix
+++ b/pkgs/by-name/he/helvum/package.nix
@@ -1,6 +1,5 @@
 { lib
 , cargo
-, clang
 , desktop-file-utils
 , fetchFromGitLab
 , glib
@@ -35,7 +34,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    clang
     meson
     ninja
     pkg-config
