From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parinfer: 0.4.3 -> 0.4.3-unstable-2024-05-07
Date: Sat, 25 Jan 2025 11:18:22 +0000
Message-ID: <376660.patch.5ebfbda70afc@nixpkgs.nixlore.dev>
In-Reply-To: <376660@nixpkgs.nixlore.dev>
References: <376660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376660/commits/5ebfbda70afc2ed374f089f822004541d6a9fb50
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last release was in 2020.  Untested, but required for fetchCargoVendor
compatibility.
---
 pkgs/by-name/pa/parinfer-rust/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parinfer-rust/package.nix b/pkgs/by-name/pa/parinfer-rust/package.nix
index d300092b1907..9d27d971c187 100644
--- a/pkgs/by-name/pa/parinfer-rust/package.nix
+++ b/pkgs/by-name/pa/parinfer-rust/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "parinfer-rust";
-  version = "0.4.3";
+  version = "0.4.3-unstable-2024-05-07";
 
   src = fetchFromGitHub {
     owner = "eraserhd";
     repo = "parinfer-rust";
-    rev = "v${version}";
-    sha256 = "0hj5in5h7pj72m4ag80ing513fh65q8xlsf341qzm3vmxm3y3jgd";
+    rev = "d84828b453e158d06406f6b5e9056f6b54ff76c9";
+    sha256 = "sha256-Q2fYogfn5QcNDEie4sUaVydAmDmcFXnsvz35cxPCf+M=";
   };
 
-  cargoHash = "sha256-PW9LIQamQfusaijyJ2R9xe29LhM0GNf9BdxI9vkjVdE=";
+  cargoHash = "sha256-r0IXAft7QsZz9dWyzix243Lt8zuP9CW9iuHbFnNEM10=";
 
   nativeBuildInputs = [
     llvmPackages.clang
