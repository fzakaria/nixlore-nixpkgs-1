From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pkgs/development/interpreters/lua-5/hooks: remove unused setup-hook.sh
Date: Sat, 16 Nov 2024 03:07:52 +0000
Message-ID: <356338.patch.eef615f8ad19@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/eef615f8ad19e9928cf550d27f605e1f2c9a7130
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in 6427d04c2364b79e07d59c0853f86be65e4b7fd0.

(cherry picked from commit e236ed17198817396e25a4c471fa4f9e35c9a218)
---
 pkgs/development/interpreters/lua-5/hooks/setup-hook.sh | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/development/interpreters/lua-5/hooks/setup-hook.sh

diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
deleted file mode 100644
index 0e9aa689706e..000000000000
--- a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-# set -e
-
-source ./utils.sh
-addEnvHooks "$hostOffset" addToLuaPath
