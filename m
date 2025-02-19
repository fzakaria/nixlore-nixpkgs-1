From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matomo: update patch
Date: Wed, 19 Feb 2025 17:53:02 +0000
Message-ID: <383445.patch.eb5292e64392@nixpkgs.nixlore.dev>
In-Reply-To: <383445@nixpkgs.nixlore.dev>
References: <383445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383445/commits/eb5292e643921a6196333a97c054eaf442b956fb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7cfdadc2e2f424a814f0d9f7e338e32b9fdade8)
---
 .../matomo/make-localhost-default-database-host.patch       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch b/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch
index 5af8ef860b2f..a716586bcf4e 100644
--- a/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch
+++ b/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch
@@ -1,8 +1,8 @@
 diff --git a/plugins/Installation/FormDatabaseSetup.php b/plugins/Installation/FormDatabaseSetup.php
-index 74de2535b4..bc172ad0eb 100644
+index 97c7e74460..d70e83d155 100644
 --- a/plugins/Installation/FormDatabaseSetup.php
 +++ b/plugins/Installation/FormDatabaseSetup.php
-@@ -82,7 +82,7 @@ class FormDatabaseSetup extends QuickForm2
+@@ -96,7 +96,7 @@ class FormDatabaseSetup extends QuickForm2
  
  
          $defaults = array(
@@ -10,4 +10,4 @@ index 74de2535b4..bc172ad0eb 100644
 +            'host'          => 'localhost',
              'type'          => $defaultDatabaseType,
              'tables_prefix' => 'matomo_',
-         );
+             'schema'        => 'Mysql',
