From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] materialize: drop useless libclang
Date: Tue, 03 Dec 2024 18:04:58 +0000
Message-ID: <361500.patch.560b52ac96c8@nixpkgs.nixlore.dev>
In-Reply-To: <361500@nixpkgs.nixlore.dev>
References: <361500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361500/commits/560b52ac96c82f86f6f7c045d86798e8a59d8444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialize/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index f52fb40e64fe..90afc8e69616 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -13,7 +13,6 @@
   darwin,
 
   # buildInputs
-  libclang,
   openssl,
   rdkafka,
   apple-sdk_11,
@@ -138,7 +137,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
-      libclang
       openssl
       rdkafka
     ]
