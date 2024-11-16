From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pkgs/development/libraries/kde-framworks/kdoctools: remove unused setup-hook.sh
Date: Sat, 16 Nov 2024 03:07:50 +0000
Message-ID: <356338.patch.f7b0546871a5@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/f7b0546871a5dcfa92eae9044f9f2293c7d4f0e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in eb604134f7fdd95c78d7979e826cd165b1f627f2 but never
referenced.

(cherry picked from commit 6074f9008d5b8779f84a5d7346d2400d11952ed5)
---
 .../libraries/kde-frameworks/kdoctools/setup-hook.sh         | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh

diff --git a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh b/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
deleted file mode 100644
index 2928d9b34dbe..000000000000
--- a/pkgs/development/libraries/kde-frameworks/kdoctools/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addXdgData() {
-    addToSearchPath XDG_DATA_DIRS "$1/share"
-}
-
-addEnvHooks "$targetOffset" addXdgData
