From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helvum: remove unused clang from build closure
Date: Tue, 03 Dec 2024 23:49:18 +0000
Message-ID: <361601.patch.b31c456aa83d@nixpkgs.nixlore.dev>
In-Reply-To: <361601@nixpkgs.nixlore.dev>
References: <361601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361601/commits/b31c456aa83d95c948d65d7fc70b948c37421b05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9312eba0833e7beb2fe7ab718684a358309ac282)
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
