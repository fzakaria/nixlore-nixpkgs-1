From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vifm: 0.13 -> 0.14
Date: Sun, 09 Feb 2025 08:27:52 +0000
Message-ID: <380559.patch.cc1de63fd1bf@nixpkgs.nixlore.dev>
In-Reply-To: <380559@nixpkgs.nixlore.dev>
References: <380559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380559/commits/cc1de63fd1bf028b1e5804d6f27f078a83907f65
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that handling of `vifmrc` changed quite a bit.

Changes: https://github.com/vifm/vifm/releases/tag/v0.14
---
 pkgs/by-name/vi/vifm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vifm/package.nix b/pkgs/by-name/vi/vifm/package.nix
index 01c841050cad..0a2e023a46d5 100644
--- a/pkgs/by-name/vi/vifm/package.nix
+++ b/pkgs/by-name/vi/vifm/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = if isFullPackage then "vifm-full" else "vifm";
-  version = "0.13";
+  version = "0.14";
 
   src = fetchurl {
     url = "https://github.com/vifm/vifm/releases/download/v${version}/vifm-${version}.tar.bz2";
-    hash = "sha256-DZKTdJp5QHat6Wfs3EfRQdheRQNwWUdlORvfGpvUUHU=";
+    hash = "sha256-JxTdTO9OU+eomAroRF6IJ5EE+BXUf0F/oLit/i89G+0=";
   };
 
   nativeBuildInputs = [
