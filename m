From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] php85Extensions.pdo_oci: mark as broken
Date: Fri, 04 Jul 2025 06:19:02 +0000
Message-ID: <422308.patch.03ab222b3fdc@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/03ab222b3fdc57c44f881c02017d20d997cc09eb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_oci/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/pdo_oci/default.nix b/pkgs/development/php-packages/pdo_oci/default.nix
index 4815ed293c26..1600cfb69d52 100644
--- a/pkgs/development/php-packages/pdo_oci/default.nix
+++ b/pkgs/development/php-packages/pdo_oci/default.nix
@@ -25,5 +25,6 @@ buildPecl {
     license = lib.licenses.php301;
     homepage = "https://pecl.php.net/package/pdo_oci";
     teams = [ lib.teams.php ];
+    broken = lib.versionAtLeast php.version "8.5";
   };
 }
