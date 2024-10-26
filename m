From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mollysocket: 1.4.1 -> 1.5.0
Date: Sat, 26 Oct 2024 02:42:40 +0000
Message-ID: <351328.patch.d703416b133c@nixpkgs.nixlore.dev>
In-Reply-To: <351328@nixpkgs.nixlore.dev>
References: <351328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351328/commits/d703416b133c4b88c13e489281dcb7c993eedfcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mollysocket/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mollysocket/package.nix b/pkgs/by-name/mo/mollysocket/package.nix
index 6c9e18cc8f15..24bfc5e90c13 100644
--- a/pkgs/by-name/mo/mollysocket/package.nix
+++ b/pkgs/by-name/mo/mollysocket/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mollysocket";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "mollyim";
     repo = "mollysocket";
     rev = version;
-    hash = "sha256-vE5J4BKYmVqtowfxDDTOwFKws7phYRm9xKFPiDNuNn4=";
+    hash = "sha256-f1wlJAQwRaYUeQbOPvku6EERUvhWIJ3pmQBMr566DYo=";
   };
 
-  cargoHash = "sha256-s/EhX5o6XuUqcrqhXY274MyWhRukgetfIZKQ4XNlq6Y=";
+  cargoHash = "sha256-TQBFBxt3H1rcTjasXdmpWl+AZuiBPZVuVFd5YvUQ5Z4=";
 
   nativeBuildInputs = [
     pkg-config
