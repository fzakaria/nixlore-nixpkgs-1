From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests/lua-5: fix `checkInterpreterPath` test name
Date: Sat, 15 Mar 2025 14:13:12 +0000
Message-ID: <390140.patch.e3864d7d8988@nixpkgs.nixlore.dev>
In-Reply-To: <390140@nixpkgs.nixlore.dev>
References: <390140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390140/commits/e3864d7d8988652b939e9217cbd122edb2bdc57b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking a path location, not a patch.
---
 pkgs/development/interpreters/lua-5/tests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/tests/default.nix b/pkgs/development/interpreters/lua-5/tests/default.nix
index 6d879ce43292..19146fdeb06e 100644
--- a/pkgs/development/interpreters/lua-5/tests/default.nix
+++ b/pkgs/development/interpreters/lua-5/tests/default.nix
@@ -60,7 +60,7 @@ let
 in
 pkgs.recurseIntoAttrs {
 
-  checkInterpreterPatch =
+  checkInterpreterPath =
     let
       golden_LUA_PATH = golden_LUA_PATHS.${lib.versions.majorMinor lua.version};
     in
