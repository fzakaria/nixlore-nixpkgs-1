From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ideamaker: remove unused file
Date: Sun, 09 Mar 2025 15:35:52 +0000
Message-ID: <388453.patch.05a895b39811@nixpkgs.nixlore.dev>
In-Reply-To: <388453@nixpkgs.nixlore.dev>
References: <388453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388453/commits/05a895b39811cdb6b074503a60d689f162c56bb4
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/bootstrap.patch | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100644 pkgs/by-name/id/ideamaker/bootstrap.patch

diff --git a/pkgs/by-name/id/ideamaker/bootstrap.patch b/pkgs/by-name/id/ideamaker/bootstrap.patch
deleted file mode 100644
index 8c61148b8bc2..000000000000
--- a/pkgs/by-name/id/ideamaker/bootstrap.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff -ur openexr-v2.2.0-src-orig/OpenEXR/bootstrap openexr-v2.2.0-src/OpenEXR/bootstrap
---- OpenEXR/bootstrap	2015-03-31 01:02:41.000000000 -0400
-+++ OpenEXR/bootstrap	2015-03-31 01:03:35.000000000 -0400
-@@ -47,11 +47,6 @@
-     fi
- }
- 
--# Check if /usr/local/share/aclocal exists
--if [ -d /usr/local/share/aclocal ]; then
--	ACLOCAL_INCLUDE="$ACLOCAL_INCLUDE -I /usr/local/share/aclocal"
--fi	
--
- run_cmd aclocal -I m4 $ACLOCAL_INCLUDE
- run_cmd $LIBTOOLIZE --automake --copy
- run_cmd automake --add-missing --copy
\ No newline at end of file
