From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 0.10.0 -> 0.20.2
Date: Tue, 18 Mar 2025 10:20:23 +0000
Message-ID: <390915.patch.06bbe4080aaf@nixpkgs.nixlore.dev>
In-Reply-To: <390915@nixpkgs.nixlore.dev>
References: <390915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390915/commits/06bbe4080aafeb1021c472ea9459d284f322a3a1
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/carthage-software/mago/compare/refs/tags/0.10.0...0.20.2

Changelog: https://github.com/carthage-software/mago/releases/tag/0.20.2
---
 pkgs/by-name/ma/mago/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 691fa58d9964..d4003bc7914f 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mago";
-  version = "0.10.0";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = version;
-    hash = "sha256-NYAlLJsKI+twrlryVumjsOnY3xvEeLTO/rAFTZtE+KU=";
+    hash = "sha256-XRPP57ylTLodOCzRTLO1IXLq9Yuk/vkDovSlMcushy0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-0AnJIrA15WC3LPiokwuX9w9riaaL5s2vqwhj4XRa6LM=";
+  cargoHash = "sha256-Mlxs0ApYOOHNYEt2AWuOixLqBJrJ/++Gy+EFGsb9wKM=";
 
   env = {
     # Get openssl-sys to use pkg-config
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     tests.version = testers.testVersion {
       package = mago;
       command = "mago --version";
-      version = "mago-cli ${version}";
+      version = "mago ${version}";
     };
   };
 
