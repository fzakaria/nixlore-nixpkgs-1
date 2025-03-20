From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gd: remove unneeded format hardening disable
Date: Thu, 20 Mar 2025 09:38:28 +0000
Message-ID: <391525.patch.8eade7749867@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/8eade7749867597c442c954eb98ec0a6e622dd0f
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index a7bb0c5d273c..e74e3f7cedfe 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -36,8 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  hardeningDisable = [ "format" ];
-
   configureFlags = [
     "--enable-gd-formats"
   ]
