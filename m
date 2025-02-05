From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-tools: 1.222.0 -> 1.222.1
Date: Wed, 05 Feb 2025 17:52:35 +0000
Message-ID: <379664.patch.984e9bebdeea@nixpkgs.nixlore.dev>
In-Reply-To: <379664@nixpkgs.nixlore.dev>
References: <379664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379664/commits/984e9bebdeea6b96d4c0cede5099f2417e9948f3
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index 3b520c2d3f6c..7591cfb1bdaf 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -6,19 +6,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasm-tools";
-  version = "1.222.0";
+  version = "1.222.1";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-mSDbdmepLUiwqEjNfrG89lnt14IJa6hDwnnRea/Asl8=";
+    hash = "sha256-f2t6KV3lZJjnlENAy0IzskPH8Sw08GkJ7Ga1yz2bQpE=";
     fetchSubmodules = true;
   };
 
   # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
   auditable = false;
-  cargoHash = "sha256-SqqOPFR+MkZTZ2eD/X9dcLGzxDQ0BOD1B67rhzCQ/PI=";
+  cargoHash = "sha256-HSXkpSidO4fU7upGORBzXEVsqkJf2ViCp6Aq1vKy5wc=";
   cargoBuildFlags = [
     "--package"
     "wasm-tools"
