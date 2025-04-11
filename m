From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.phalcon: remove broken flag
Date: Fri, 11 Apr 2025 18:42:45 +0000
Message-ID: <397983.patch.6a2be790086d@nixpkgs.nixlore.dev>
In-Reply-To: <397983@nixpkgs.nixlore.dev>
References: <397983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397983/commits/6a2be790086d77cececa140f224bde065b3cdda9
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

php 8.4 is supported since 5.9.2
---
 pkgs/development/php-packages/phalcon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
index 6202a1adc7ab..d36cf582fbe6 100644
--- a/pkgs/development/php-packages/phalcon/default.nix
+++ b/pkgs/development/php-packages/phalcon/default.nix
@@ -37,6 +37,5 @@ buildPecl rec {
     license = licenses.bsd3;
     homepage = "https://phalcon.io";
     maintainers = teams.php.members ++ [ maintainers.krzaczek ];
-    broken = lib.versionAtLeast php.version "8.4";
   };
 }
