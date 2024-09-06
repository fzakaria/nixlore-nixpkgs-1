From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! services.postgresql: Improve ensureDatabases
Date: Fri, 06 Sep 2024 04:25:16 +0000
Message-ID: <339977.patch.9d9faf9e4cef@nixpkgs.nixlore.dev>
In-Reply-To: <339977@nixpkgs.nixlore.dev>
References: <339977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339977/commits/9d9faf9e4cef0b15aa53bb61c09eb66e835c4d16
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index e8e483818446..eb1243fc847c 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -171,23 +171,6 @@ in
                 The keys are the options and the values are the values to pass.
 
                 See: https://www.postgresql.org/docs/current/sql-createdatabase.html
-
-                [ WITH ] [ OWNER [=] user_name ]
-                      [ TEMPLATE [=] template ]
-                      [ ENCODING [=] encoding ]
-                      [ STRATEGY [=] strategy ]
-                      [ LOCALE [=] locale ]
-                      [ LC_COLLATE [=] lc_collate ]
-                      [ LC_CTYPE [=] lc_ctype ]
-                      [ ICU_LOCALE [=] icu_locale ]
-                      [ ICU_RULES [=] icu_rules ]
-                      [ LOCALE_PROVIDER [=] locale_provider ]
-                      [ COLLATION_VERSION = collation_version ]
-                      [ TABLESPACE [=] tablespace_name ]
-                      [ ALLOW_CONNECTIONS [=] allowconn ]
-                      [ CONNECTION LIMIT [=] connlimit ]
-                      [ IS_TEMPLATE [=] istemplate ]
-                      [ OID [=] oid ]
               '';
               example = {
                 template = "template0";
