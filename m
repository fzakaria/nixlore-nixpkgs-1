From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aliases: add calligra alias
Date: Fri, 27 Sep 2024 18:56:15 +0000
Message-ID: <344930.patch.79a8ac5d96fb@nixpkgs.nixlore.dev>
In-Reply-To: <344930@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930/commits/79a8ac5d96fbb131eab590153370d0df5fb6a4b2
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is now called kdePackages.calligra.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bcaf0dc28f39..0a7102d03950 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -215,6 +215,7 @@ mapAliases {
 
   ### C ###
 
+  calligra = kdePackages.calligra; # Added 2024-09-27
   callPackage_i686 = pkgsi686Linux.callPackage;
   cadence = throw "cadence has been removed from nixpkgs, as it was archived upstream"; # Added 2023-10-28
   cask = emacs.pkgs.cask; # Added 2022-11-12
