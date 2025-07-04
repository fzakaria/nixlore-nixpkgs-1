From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] php85Extensions.ioncube-loader: mark as broken
Date: Fri, 04 Jul 2025 06:19:00 +0000
Message-ID: <422308.patch.83dcbd1d225f@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/83dcbd1d225f2da2d8922f78ead9705e90a88819
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/ioncube-loader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/ioncube-loader/default.nix b/pkgs/development/php-packages/ioncube-loader/default.nix
index 07c941094c6e..9362a6214754 100644
--- a/pkgs/development/php-packages/ioncube-loader/default.nix
+++ b/pkgs/development/php-packages/ioncube-loader/default.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation {
       "aarch64-linux"
       "aarch64-darwin"
     ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
