From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallust: 3.1.0 -> 3.2.0
Date: Sat, 22 Feb 2025 00:05:10 +0000
Message-ID: <384083.patch.0d4f041f9aef@nixpkgs.nixlore.dev>
In-Reply-To: <384083@nixpkgs.nixlore.dev>
References: <384083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384083/commits/0d4f041f9aef26a52611e4624fedcf5530583fb1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[changelog](https://codeberg.org/explosion-mental/wallust/releases/tag/3.2.0)
---
 pkgs/by-name/wa/wallust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
index 47c789cc01e4..85145de6f34d 100644
--- a/pkgs/by-name/wa/wallust/package.nix
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -8,7 +8,7 @@
   installShellFiles,
 }:
 let
-  version = "3.1.0";
+  version = "3.2.0";
 in
 rustPlatform.buildRustPackage {
   pname = "wallust";
@@ -19,11 +19,11 @@ rustPlatform.buildRustPackage {
     owner = "explosion-mental";
     repo = "wallust";
     rev = version;
-    hash = "sha256-Tad+zyhmTr734GEW0A4SNrfWzqcL0gLFsM6MoMrV17k=";
+    hash = "sha256-71vLHuzLcNTvwE7j6iIQZJWD18IQnA0OwF/cOAZCLL8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Kd+03yERyTxBJ5GSVQQqY4PxV7DfE1REeh43RpSfJNo=";
+  cargoHash = "sha256-TxlGzfupx9661T8nGvSxurz9cxc9C3udOnoU3PXVCdQ=";
 
   nativeBuildInputs = [
     makeWrapper
