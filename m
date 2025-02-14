From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxipng: 9.1.3 -> 9.1.4
Date: Fri, 14 Feb 2025 22:43:02 +0000
Message-ID: <382156.patch.a4b27b3f7b23@nixpkgs.nixlore.dev>
In-Reply-To: <382156@nixpkgs.nixlore.dev>
References: <382156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382156/commits/a4b27b3f7b23dc007d05d98b6428ab86dd8558ba
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shssoichiro/oxipng/releases/tag/v9.1.4
---
 pkgs/by-name/ox/oxipng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxipng/package.nix b/pkgs/by-name/ox/oxipng/package.nix
index def5dee39458..b661fd536110 100644
--- a/pkgs/by-name/ox/oxipng/package.nix
+++ b/pkgs/by-name/ox/oxipng/package.nix
@@ -7,7 +7,7 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "9.1.3";
+  version = "9.1.4";
   pname = "oxipng";
 
   # do not use fetchCrate (only repository includes tests)
@@ -15,11 +15,11 @@ rustPlatform.buildRustPackage rec {
     owner = "shssoichiro";
     repo = "oxipng";
     tag = "v${version}";
-    hash = "sha256-8EOEcIw10hCyYi9SwDLDZ8J3ezLXa30RUY5I9ksfqTs=";
+    hash = "sha256-cwujBgvGdNvD8vKp3+jNxcxkw/+M2FooNgsw+RejyrM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-4c9YcIQRZsbDJvl8P9Pkd3atTVM+RbQ/4BMb7rE84po=";
+  cargoHash = "sha256-Z0otTCFwtGuSC1XBM3jcgGDFPZuMzQikZaYCnR+S6Us=";
 
   # See https://github.com/shssoichiro/oxipng/blob/14b8b0e93a/.cargo/config.toml#L5
   nativeCheckInputs = [ qemu ];
