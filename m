From: "Aaqa Ishtyaq" <aaqaishtyaq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iay: 0.4.2 -> 0.4.3
Date: Thu, 02 Jan 2025 11:18:12 +0000
Message-ID: <370190.patch.1b2240f4e8f2@nixpkgs.nixlore.dev>
In-Reply-To: <370190@nixpkgs.nixlore.dev>
References: <370190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370190/commits/1b2240f4e8f2cd335e40f52d274d1fa1354fbc14
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates `iay` package to the new `patch` release
---
 pkgs/tools/misc/iay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
index 22b184685830..b50a0e01a1da 100644
--- a/pkgs/tools/misc/iay/default.nix
+++ b/pkgs/tools/misc/iay/default.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iay";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "aaqaishtyaq";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-vk+1RbAmzRf2bbvbSpO+upVW4VrtYWM+5iiH73N+dsc=";
+    sha256 = "";
   };
 
   cargoHash = "sha256-+PpmxVPyRx/xF7jQGy/07xqALmdNp2uL3HZVOeRicqY=";
