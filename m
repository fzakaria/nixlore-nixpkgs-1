From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swc: 0.91.69 -> 0.91.369
Date: Mon, 19 Aug 2024 14:02:50 +0000
Message-ID: <335823.patch.a2e3831d1d7c@nixpkgs.nixlore.dev>
In-Reply-To: <335823@nixpkgs.nixlore.dev>
References: <335823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335823/commits/a2e3831d1d7c613c2afe639f35d8483edaa619a6
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/swc/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
index d93b4c4ec845..b9ed6d05d6f4 100644
--- a/pkgs/development/tools/swc/default.nix
+++ b/pkgs/development/tools/swc/default.nix
@@ -5,7 +5,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swc";
-  version = "0.91.69";
+  version = "0.91.369";
 
   env = {
     # swc depends on nightly features
@@ -15,12 +15,10 @@ rustPlatform.buildRustPackage rec {
   src = fetchCrate {
     pname = "swc_cli";
     inherit version;
-    hash = "sha256-8zbxE1qkEWeSYt2L5PElZeJPRuK4Yiooy8xDmCD/PYw=";
+    hash = "sha256-6n6zHMV87h1kmjzEmdE86/toHI99q2HO1EEGHUE9sg8=";
   };
 
-  cargoHash = "sha256-kRsRUOvDMRci3bN5NfhiLCWojNkSuLz3K4BfKfGYc7g=";
-
-  buildFeatures = [ "swc_core/plugin_transform_host_native" ];
+  cargoHash = "sha256-/Ku0W+L2mqVYDSkd2zRqM7UhHueXya4zjewp/xO/XlQ";
 
   meta = with lib; {
     description = "Rust-based platform for the Web";
