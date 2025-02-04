From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] fix hash
Date: Tue, 04 Feb 2025 03:27:29 +0000
Message-ID: <379249.patch.2eb4ea71dbb9@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/2eb4ea71dbb9764771905440c38e7ec4cc06e87c
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 0d5e19da058e..194ed6d4ef57 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -40,11 +40,11 @@ rustPlatform.buildRustPackage rec {
   buildAndTestSubdir = cargoRoot;
 
   sourceRoot = src.name;
-  cargoHash = lib.fakeHash;
+  cargoHash = "sha256-saJPtBSc9aiBTawTnRfnv+88YlTUxZkFyxnFDdadTUU=";
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = lib.fakeHash;
+    hash = "sha256-aB02TFERyohQA+RTMdZTu/MBclqw6fXVSVGtt0g6vhs=";
   };
 
   nativeBuildInputs =
