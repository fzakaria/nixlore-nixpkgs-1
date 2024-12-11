From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] materialize: remove darwin platforms
Date: Wed, 11 Dec 2024 15:16:00 +0000
Message-ID: <364254.patch.4c7855b228eb@nixpkgs.nixlore.dev>
In-Reply-To: <364254@nixpkgs.nixlore.dev>
References: <364254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364254/commits/4c7855b228eb8f7cbdc557b3acb80749f88df9d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialize/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/materialize/package.nix b/pkgs/by-name/ma/materialize/package.nix
index c3745ba58f47..7f5393b02890 100644
--- a/pkgs/by-name/ma/materialize/package.nix
+++ b/pkgs/by-name/ma/materialize/package.nix
@@ -190,6 +190,7 @@ rustPlatform.buildRustPackage rec {
     description = "Streaming SQL materialized view engine for real-time applications";
     license = lib.licenses.bsl11;
     platforms = lib.platforms.unix;
+    badPlatform = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ petrosagg ];
     mainProgram = "environmentd";
   };
