From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] postgresql18Packages.pg_hint_plan: add note about upstream ticket
Date: Mon, 07 Jul 2025 12:35:01 +0000
Message-ID: <423189.patch.53c381fdf368@nixpkgs.nixlore.dev>
In-Reply-To: <423189@nixpkgs.nixlore.dev>
References: <423189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423189/commits/53c381fdf368991575005a4cb39dcc17ae918454
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index ac7c46041125..10b86ef58d97 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -7,6 +7,7 @@
 
 let
   sources = {
+    # For v18, see https://github.com/ossc-db/pg_hint_plan/issues/224
     "17" = {
       version = "1.7.0";
       hash = "sha256-MNQMePDmGxC8OFIJuVJrhfgU566vkng00+tjeGpGKvs=";
