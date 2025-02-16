From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: fix build after icu update
Date: Sun, 16 Feb 2025 10:32:25 +0000
Message-ID: <382531.patch.97bb59b0d61d@nixpkgs.nixlore.dev>
In-Reply-To: <382531@nixpkgs.nixlore.dev>
References: <382531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382531/commits/97bb59b0d61d02dff14041a97d19c3eaa2851633
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 5b13c1aac03f..7cc1226453b5 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -14,7 +14,7 @@
   libcap,
   coreutils,
   clucene_core_2,
-  icu,
+  icu75,
   libexttextcat,
   openldap,
   libsodium,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
       zlib
       lz4
       clucene_core_2
-      icu
+      icu75
       libexttextcat
       openldap
       libsodium
