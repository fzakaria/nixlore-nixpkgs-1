From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwg-look: 1.0.0 -> 1.0.2
Date: Fri, 17 Jan 2025 02:02:23 +0000
Message-ID: <374430.patch.4d4d459a922a@nixpkgs.nixlore.dev>
In-Reply-To: <374430@nixpkgs.nixlore.dev>
References: <374430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374430/commits/4d4d459a922ad8477d8565a63262a9b82fe0f417
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nwg-piotr/nwg-look/compare/v1.0.0...v1.0.2
---
 pkgs/by-name/nw/nwg-look/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-look/package.nix b/pkgs/by-name/nw/nwg-look/package.nix
index a26f96ffae15..e73c890e3f88 100644
--- a/pkgs/by-name/nw/nwg-look/package.nix
+++ b/pkgs/by-name/nw/nwg-look/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "nwg-look";
-  version = "1.0.0";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-look";
     rev = "v${version}";
-    hash = "sha256-agNd9RS8c9uopwv6uNpZb2zco3K7M6HVNwDT7dm5Ll0=";
+    hash = "sha256-fvL7AGplIGlSEXlV3lCrBogAu2rD2XZKYTfHKK6Ztjc=";
   };
 
   vendorHash = "sha256-J9Wc5MCgztzzYnjm3lAREmYLGPyuCX9Xr+qhAwf9Fzg=";
