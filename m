From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] php83: imap extension is available on PHP <= 8.3
Date: Fri, 04 Jul 2025 06:18:50 +0000
Message-ID: <422308.patch.3338b4e3f27c@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/3338b4e3f27c8e9605fcfb3ad7a20a51475237e8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5a2781659262..793d2b49cde2 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -822,7 +822,7 @@ lib.makeScope pkgs.newScope (
               ];
             }
           ]
-          ++ lib.optionals (lib.versionOlder php.version "8.3") [
+          ++ lib.optionals (lib.versionOlder php.version "8.4") [
             # Using version from PECL on new PHP versions.
             {
               name = "imap";
