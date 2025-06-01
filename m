From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openttd: remove unused flags
Date: Sun, 01 Jun 2025 23:26:24 +0000
Message-ID: <413072.patch.da907856cb22@nixpkgs.nixlore.dev>
In-Reply-To: <413072@nixpkgs.nixlore.dev>
References: <413072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413072/commits/da907856cb22ece07d3e3af33b522e58be13dd74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 1f797e5fbc7a..6ab87adffd4b 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -107,10 +107,6 @@ stdenv.mkDerivation rec {
       libjack2
     ];
 
-  prefixKey = "--prefix-dir=";
-
-  configureFlags = [ "--without-liblzo2" ];
-
   postPatch = ''
     substituteInPlace src/music/fluidsynth.cpp \
       --replace-fail "/usr/share/soundfonts/default.sf2" \
