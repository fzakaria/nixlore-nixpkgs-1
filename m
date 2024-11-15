From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pkgs/by-name/re/rep-gtk: remove unused setup-hook.sh
Date: Fri, 15 Nov 2024 19:12:15 +0000
Message-ID: <356254.patch.db3eb4856cdb@nixpkgs.nixlore.dev>
In-Reply-To: <356254@nixpkgs.nixlore.dev>
References: <356254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356254/commits/db3eb4856cdbfdc87a857f43ea3502dfd9e89b4f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in f19ed980a2b037b2c72edc974c5b83ea292e6490 as a
duplicate and never referenced.
---
 pkgs/by-name/re/rep-gtk/setup-hook.sh | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/by-name/re/rep-gtk/setup-hook.sh

diff --git a/pkgs/by-name/re/rep-gtk/setup-hook.sh b/pkgs/by-name/re/rep-gtk/setup-hook.sh
deleted file mode 100644
index 4d875b693304..000000000000
--- a/pkgs/by-name/re/rep-gtk/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addRepDLLoadPath () {
-    addToSearchPath REP_DL_LOAD_PATH $1/lib/rep
-}
-
-addEnvHooks "$hostOffset" addRepDLLoadPath
