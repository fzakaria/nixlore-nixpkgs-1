From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] nufetch-for-nixos-module: updated rev and sha256
Date: Wed, 28 May 2025 15:48:49 +0000
Message-ID: <411780.patch.2c545c4be4c8@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/2c545c4be4c830642bb85d5a3da306d64d789bf9
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufetch-for-nixos-module/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
index e2d7df8aaba3..6fc8f3c8db81 100644
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -10,8 +10,8 @@ let
   src = fetchFromGitHub {
     owner = "gignsky";
     repo = "nufetch";
-    rev = "feature/add-non-flake-files";
-    sha256 = "onoGbqhqSGTHosaVFwFqJEaFPgkgAgtvFhiIjfsw3pQ=";
+    rev = "main";
+    sha256 = "DVxDyHIrOoSn9p2OVvBw1wqTHkOrU2XNFhTOwgvMK2s=";
   };
 
   overlay = import "${src}/nix/overlays/neofetch-patch-nixos-module.nix";
