From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pomsky: re-enable tests
Date: Fri, 17 May 2024 18:52:35 +0000
Message-ID: <312505.patch.cdee78df834d@nixpkgs.nixlore.dev>
In-Reply-To: <312505@nixpkgs.nixlore.dev>
References: <312505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312505/commits/cdee78df834df6d5d62ddf1f96d64e6c87dc1d1f
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/pomsky/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/text/pomsky/default.nix b/pkgs/tools/text/pomsky/default.nix
index 65b67b58fa40..7d786e7f722b 100644
--- a/pkgs/tools/text/pomsky/default.nix
+++ b/pkgs/tools/text/pomsky/default.nix
@@ -31,9 +31,6 @@ rustPlatform.buildRustPackage rec {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
-  # thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: invalid option '--test-threads''
-  doCheck = false;
-
   meta = with lib; {
     description = "A portable, modern regular expression language";
     mainProgram = "pomsky";
