From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:31 +0000
Message-ID: <404690.patch.840d87ab478c@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/840d87ab478c8ee87d151431144073270eefd78a
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 4d5ed39f3e92..2c74343c7c30 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -22,14 +22,6 @@ pkgs.stdenv.mkDerivation rec {
     pkgs.makeWrapper
   ];
 
-  configurePhase = ''
-  
-  '';
-
-  buildPhase = ''
-    
-  '';
-
   installPhase = ''
     mkdir -p $out/bin/ $out/share/licenses/doas-keepenv $out/share/doc/doas-keepenv
     install -m 755 doas-keepenv $out/bin
