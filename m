From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-3ds: 0.1.3 -> 0.1.4
Date: Thu, 20 Mar 2025 21:27:53 +0000
Message-ID: <391670.patch.e2511a2de778@nixpkgs.nixlore.dev>
In-Reply-To: <391670@nixpkgs.nixlore.dev>
References: <391670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391670/commits/e2511a2de77809b898c6a76b17a2dd45b40c6965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-3ds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
index 3fa0edd168bd..01bd90334b72 100644
--- a/pkgs/by-name/ca/cargo-3ds/package.nix
+++ b/pkgs/by-name/ca/cargo-3ds/package.nix
@@ -6,17 +6,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cargo-3ds";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "rust3ds";
     repo = "cargo-3ds";
     tag = "v${version}";
-    hash = "sha256-G1XSpvE94gcamvyKKzGZgj5QSwkBNbYWYdZ17ScwW90=";
+    hash = "sha256-APi1K5LtdHFI5kjPfZUOFcsZ/xoQixjKq5xZxwlW9CE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-X2n7htrvRPLJkQKONz26hbgXmB8JYafdG1/a0LRGEgs=";
+  cargoHash = "sha256-2JpBm0ahgiL4KSM4J/nQRbdo3MDZgZj6EDg7Jr5ZanA=";
 
   # Integration tests do not run in Nix build environment due to needing to
   # create and build Cargo workspaces.
