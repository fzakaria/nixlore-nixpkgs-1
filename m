From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] bencodetools: nixfmt
Date: Sun, 24 Nov 2024 15:38:01 +0000
Message-ID: <358742.patch.6bdb3bebf3a2@nixpkgs.nixlore.dev>
In-Reply-To: <358742@nixpkgs.nixlore.dev>
References: <358742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358742/commits/6bdb3bebf3a2d082a1a4313bcbe61fa5ad6bb070
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6b1d5c1e21895ec524027e14f4f7112f5553526)
---
 pkgs/by-name/be/bencodetools/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bencodetools/package.nix b/pkgs/by-name/be/bencodetools/package.nix
index 3ea2307397b7..f21b250a4cff 100644
--- a/pkgs/by-name/be/bencodetools/package.nix
+++ b/pkgs/by-name/be/bencodetools/package.nix
@@ -23,9 +23,7 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  configureFlags = [
-    (lib.strings.withFeature false "python")
-  ];
+  configureFlags = [ (lib.strings.withFeature false "python") ];
 
   # installCheck instead of check due to -install_name'd library on Darwin
   doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
