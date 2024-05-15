From: "Pietro Benati Carrara" <pbcarrara@inf.ufrgs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: add libpipewire for audio sharing
Date: Wed, 15 May 2024 18:35:17 +0000
Message-ID: <312014.patch.1df1d3bfc848@nixpkgs.nixlore.dev>
In-Reply-To: <312014@nixpkgs.nixlore.dev>
References: <312014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312014/commits/1df1d3bfc8482968e453c78cd6aca71d238ca489
X-GitHub-Login: PietroCarrara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 8b06a570dedc..2a25e617b9b9 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     pipewire
+    pipewire.dev
     libpulseaudio
     stdenv.cc.cc.lib
   ];
