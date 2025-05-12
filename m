From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cozette: install psf fonts
Date: Mon, 12 May 2025 17:36:28 +0000
Message-ID: <406514.patch.5f901beab430@nixpkgs.nixlore.dev>
In-Reply-To: <406514@nixpkgs.nixlore.dev>
References: <406514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406514/commits/5f901beab4301b438627872bd4d55d5cd10d4402
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index ad640a6a6077..9451904db4d8 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -24,6 +24,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.otb -t $out/share/fonts/misc
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
+    install -Dm644 *.psf -t $out/share/consolefonts
 
     runHook postInstall
   '';
