From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pkgs/development/interpreters/lua-5/hooks: remove unused setup-hook.sh
Date: Fri, 15 Nov 2024 19:12:14 +0000
Message-ID: <356254.patch.e236ed171988@nixpkgs.nixlore.dev>
In-Reply-To: <356254@nixpkgs.nixlore.dev>
References: <356254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356254/commits/e236ed17198817396e25a4c471fa4f9e35c9a218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in 6427d04c2364b79e07d59c0853f86be65e4b7fd0.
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
