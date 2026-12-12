From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.10.12 -> 0.12.0
Date: Sat, 12 Dec 2026 12:38:33 +0000
Message-ID: <601319.patch.5feb744313e3@nixpkgs.nixlore.dev>
In-Reply-To: <601319@nixpkgs.nixlore.dev>
References: <601319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601319/commits/5feb744313e30632d255b4c42afd0d28f902ce6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 09cd431459c7..85af076f57c0 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -16,13 +16,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.10.12";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "Watfaq-legacy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P/4cQMeqqGm2uLsd2cCdXMBFR2OXb/DwESUc9yuGTJQ=";
+    hash = "sha256-FH0Y8KzAEYX4pJs19ycxGfMS6pY/Ln0NbsxAvBxBCz0=";
   };
 
   patches = [
@@ -30,13 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./skip-npm-ci.patch
   ];
 
-  cargoHash = "sha256-gjrFMslfS6tNca/AADhArYnPIEam6vkcdBWKVdE5b6I=";
+  cargoHash = "sha256-RNtseWMb9AXLiV2eoGjjrA2swV+QDm617+Ynxplcu7k=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
-    hash = "sha256-HdM2VyRBSDlTZiJ1iuclgdtAqAJiBbTTgioqnt7cdrM=";
+    hash = "sha256-qqPp+AA+UTXczM42q3yxUkYb96H9cfCaBVGMI+Zn2vU=";
   };
 
   npmRoot = "clash-dashboard";
