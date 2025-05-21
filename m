From: "stefan" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozette: include console font
Date: Wed, 21 May 2025 21:02:09 +0000
Message-ID: <409549.patch.c7102fc04773@nixpkgs.nixlore.dev>
In-Reply-To: <409549@nixpkgs.nixlore.dev>
References: <409549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409549/commits/c7102fc0477318b5c4a0a08eaa565c33b2de8d03
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index c459e6555e63..51b832d8dd66 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -24,6 +24,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm644 *.otb -t $out/share/fonts/misc
     install -Dm644 *.woff -t $out/share/fonts/woff
     install -Dm644 *.woff2 -t $out/share/fonts/woff2
+    install -Dm664 *.psf -t $out/share/consolefonts
 
     runHook postInstall
   '';
