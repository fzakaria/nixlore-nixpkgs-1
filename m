From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.toml: remove debug leftover
Date: Wed, 29 May 2024 22:05:18 +0000
Message-ID: <315732.patch.9514983467b8@nixpkgs.nixlore.dev>
In-Reply-To: <315732@nixpkgs.nixlore.dev>
References: <315732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315732/commits/9514983467b811bbea433eefb56d7507e7153bfa
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we dont need to cat CMakeLists.txt.

So you dont know about git blame ? Gooooodd
---
 pkgs/development/lua-modules/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 3291cc97cf5d..177ba7738f50 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -722,8 +722,6 @@ in
       substituteInPlace CMakeLists.txt \
         --replace-fail "TOML_PLUS_PLUS_SRC" "${tomlplusplus.src}/include/toml++" \
         --replace-fail "MAGIC_ENUM_SRC" "${magic-enum.src}/include/magic_enum"
-
-      cat CMakeLists.txt
     '';
   });
 
