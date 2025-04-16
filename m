From: "Justin Conner" <jstncnnr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: 0.14.0 -> 0.15.0
Date: Wed, 16 Apr 2025 19:52:50 +0000
Message-ID: <399307.patch.8e407aaa5f97@nixpkgs.nixlore.dev>
In-Reply-To: <399307@nixpkgs.nixlore.dev>
References: <399307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399307/commits/8e407aaa5f9716b0899b781d30f0c02e0f5a346b
X-GitHub-Login: jstncnnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index fa8533ecc983..cf6aceb59d46 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -87,14 +87,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.14.0";
+    version = "0.15.0";
 
     src = fetchFromGitHub {
       owner = "AdamCake";
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-fNCi2Wu+oOL6p8IBm6bHZ/rcaFmqoKs2DnXQ+ZA9McE=";
+      hash = "sha256-zEExwQRzDmV0xd3lcxFE2ZVfkyTFYZQe3/c0IWJ9C/c=";
     };
 
     nativeBuildInputs = [
