From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] starship: add awwpotato as a maintainer
Date: Thu, 17 Apr 2025 01:22:41 +0000
Message-ID: <399355.patch.d541468dfd1d@nixpkgs.nixlore.dev>
In-Reply-To: <399355@nixpkgs.nixlore.dev>
References: <399355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399355/commits/d541468dfd1de1d229bc98c599e5c668f9316821
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starship/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index efbc1d3e1b14..22feec90455b 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -75,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       danth
       Br1ght0ne
       Frostman
+      awwpotato
     ];
     mainProgram = "starship";
   };
