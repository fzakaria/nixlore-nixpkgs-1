From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clean-recursive: 1.1.1 -> 1.2.1
Date: Fri, 11 Dec 2026 15:39:52 +0000
Message-ID: <600857.patch.80878d7ccb6a@nixpkgs.nixlore.dev>
In-Reply-To: <600857@nixpkgs.nixlore.dev>
References: <600857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600857/commits/80878d7ccb6ae4630f1d8677b742f71385f5f039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-clean-recursive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
index fe2646d4feac..8a3491e01dd6 100644
--- a/pkgs/by-name/ca/cargo-clean-recursive/package.nix
+++ b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-clean-recursive";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "IgaguriMK";
     repo = "cargo-clean-recursive";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-9+FqRvd0s9N7mQwIf+f3+vBhaa0YQWUR0j0lv4CBOkM=";
+    sha256 = "sha256-/jYQszhLGCHs4QwRfFSIP5sDL5ex+tOMlZsQ8inEU5g=";
   };
 
-  cargoHash = "sha256-KIoRsCy/Cei1YM/94kUcgI2Twgi8kEFVNiUM+sCPMyo=";
+  cargoHash = "sha256-wQGqz4e5r5buCizpbryz2zIkD2C9CnGvGLcqel0dgqE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
