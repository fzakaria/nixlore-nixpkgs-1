From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lua-modules/overrides: remove unused inputs
Date: Sun, 16 Feb 2025 01:12:20 +0000
Message-ID: <382459.patch.b4636d14c24f@nixpkgs.nixlore.dev>
In-Reply-To: <382459@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459/commits/b4636d14c24facd6ab2ce393f2b0e50e98ea7b06
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 955333f948c4..7f134fbcbf33 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -7,10 +7,8 @@
   # plenary utilities
   which,
   findutils,
-  clang,
   coreutils,
   curl,
-  cyrus_sasl,
   dbus,
   expat,
   fetchFromGitHub,
@@ -39,7 +37,6 @@
   luajitPackages,
   lua-language-server,
   mariadb,
-  magic-enum,
   mpfr,
   neovim-unwrapped,
   openldap,
@@ -48,13 +45,10 @@
   pkg-config,
   readline,
   rustPlatform,
-  sol2,
   sqlite,
-  tomlplusplus,
   tree-sitter,
   unbound,
   vimPlugins,
-  vimUtils,
   yajl,
   zip,
   unzip,
@@ -69,7 +63,6 @@ let
     luaAtLeast
     lua
     isLuaJIT
-    isLua51
     ;
 in
 {
