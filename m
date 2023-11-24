From: "Lillian-Violet" <git@gladtherescake.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update path
Date: Fri, 24 Nov 2023 13:14:45 +0000
Message-ID: <269635.patch.05e522873b6b@nixpkgs.nixlore.dev>
In-Reply-To: <269635@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635/commits/05e522873b6b12de437818ad9afc272062c7aeb4
X-GitHub-Login: Lillian-Violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/azuredatastudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index d5de755e507c..14729ba523cc 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -120,7 +120,7 @@ in
     ];
 
     # this will most likely need to be updated when azuredatastudio's version changes
-    sqltoolsservicePath = "${targetPath}/resources/app/extensions/mssql/sqltoolsservice/Linux/4.7.1.6";
+    sqltoolsservicePath = "${targetPath}/resources/app/extensions/mssql/sqltoolsservice/Linux/4.10.1.3/";
 
     rpath = lib.concatStringsSep ":" [
       (lib.makeLibraryPath [
