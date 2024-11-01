From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] php84Extensions.phalcon: mark as broken
Date: Fri, 01 Nov 2024 18:18:34 +0000
Message-ID: <352945.patch.d4f3913b1e6e@nixpkgs.nixlore.dev>
In-Reply-To: <352945@nixpkgs.nixlore.dev>
References: <352945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352945/commits/d4f3913b1e6e36c4cd3ddd2092bf20ecd0218c26
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276605866
---
 pkgs/development/php-packages/phalcon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
index b5d89ee6a0d2..e571c746f652 100644
--- a/pkgs/development/php-packages/phalcon/default.nix
+++ b/pkgs/development/php-packages/phalcon/default.nix
@@ -33,5 +33,6 @@ buildPecl rec {
     license = licenses.bsd3;
     homepage = "https://phalcon.io";
     maintainers = teams.php.members ++ [ maintainers.krzaczek ];
+    broken = lib.versionAtLeast php.version "8.4";
   };
 }
