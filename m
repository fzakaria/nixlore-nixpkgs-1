From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ch/chromaprint/package.nix
Date: Wed, 12 Mar 2025 11:13:58 +0000
Message-ID: <389190.patch.099162f6b57f@nixpkgs.nixlore.dev>
In-Reply-To: <389190@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190/commits/099162f6b57fe10a163233558061b39d05328891
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index a0f31d08ca54..61b8766d6501 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
   checkPhase =
     let
       exampleAudio = fetchurl {
-        # Sourced from https://archive.org/details/Dvorak_Symphony_9/01.Adagio-Allegro_Molto.mp3
         name = "Dvorak_Symphony_9_1.mp3";
         url = "https://archive.org/download/Dvorak_Symphony_9/01.Adagio-Allegro_Molto.mp3";
         hash = "sha256-I+Ve3/OpL+3Joc928F8M21LhCH2eQfRtaJVx9mNOLW0=";
