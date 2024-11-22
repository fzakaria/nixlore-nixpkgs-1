From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvwm3: remove libstroke from buildInputs
Date: Fri, 22 Nov 2024 13:24:38 +0000
Message-ID: <358138.patch.55bcff938bd8@nixpkgs.nixlore.dev>
In-Reply-To: <358138@nixpkgs.nixlore.dev>
References: <358138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358138/commits/55bcff938bd8d6fb34e07378b1c6df3c931b53b6
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libstroke support was removed in 2020, drop it from buildInputs
`https://github.com/fvwmorg/fvwm3/pull/166`
---
 pkgs/by-name/fv/fvwm3/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index b32691f1cbab..613334610316 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -19,7 +19,6 @@
 , libintl
 , libpng
 , librsvg
-, libstroke
 , libxslt
 , perl
 , pkg-config
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     libintl
     libpng
     librsvg
-    libstroke
     libxslt
     perl
     python3Packages.python
