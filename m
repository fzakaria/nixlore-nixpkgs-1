From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gltron: enable parallel building
Date: Mon, 23 Dec 2024 16:14:46 +0000
Message-ID: <367678.patch.1a13741cd67e@nixpkgs.nixlore.dev>
In-Reply-To: <367678@nixpkgs.nixlore.dev>
References: <367678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367678/commits/1a13741cd67e4c2273e48d2a5be83550bb42176b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gltron/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/gltron/package.nix b/pkgs/by-name/gl/gltron/package.nix
index 39ecaceb7c9e..7ea01f14b729 100644
--- a/pkgs/by-name/gl/gltron/package.nix
+++ b/pkgs/by-name/gl/gltron/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation rec {
     SDL_sound
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = "http://www.gltron.org/";
     description = "Game based on the movie Tron";
