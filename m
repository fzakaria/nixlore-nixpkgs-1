From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clean-recursive: 1.0.0 -> 1.1.1
Date: Sat, 03 May 2025 20:44:07 +0000
Message-ID: <404002.patch.e9e0e1eb1866@nixpkgs.nixlore.dev>
In-Reply-To: <404002@nixpkgs.nixlore.dev>
References: <404002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404002/commits/e9e0e1eb1866a3a0b8aa097f16cc12af6198394f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-clean-recursive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
index 355e29db73c0..36599a86030f 100644
--- a/pkgs/by-name/ca/cargo-clean-recursive/package.nix
+++ b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
@@ -7,17 +7,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-clean-recursive";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "IgaguriMK";
     repo = "cargo-clean-recursive";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-H/t9FW7zxS+58lrvay/lmb0xFgpeJQ1dCIm0oSEtflA=";
+    sha256 = "sha256-9+FqRvd0s9N7mQwIf+f3+vBhaa0YQWUR0j0lv4CBOkM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-PcUKvVm9pKyw4sxJo9m6UJhsVURdlAwp1so199DAQBI=";
+  cargoHash = "sha256-KIoRsCy/Cei1YM/94kUcgI2Twgi8kEFVNiUM+sCPMyo=";
 
   nativeBuildInputs = [ makeWrapper ];
 
