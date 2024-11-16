From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pkgs/by-name/re/rep-gtk: remove unused setup-hook.sh
Date: Sat, 16 Nov 2024 03:07:53 +0000
Message-ID: <356338.patch.703a8f6f3db2@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/703a8f6f3db242324ca95fb65aba0446ec955d0f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in f19ed980a2b037b2c72edc974c5b83ea292e6490 as a
duplicate and never referenced.

(cherry picked from commit db3eb4856cdbfdc87a857f43ea3502dfd9e89b4f)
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
