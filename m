From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.toml: remove debug leftover
Date: Thu, 30 May 2024 13:12:48 +0000
Message-ID: <315889.patch.3248063613e4@nixpkgs.nixlore.dev>
In-Reply-To: <315889@nixpkgs.nixlore.dev>
References: <315889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315889/commits/3248063613e46a05844841672546f30eca6ad807
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we dont need to cat CMakeLists.txt.

So you dont know about git blame ? Gooooodd

(cherry picked from commit 9514983467b811bbea433eefb56d7507e7153bfa)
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
 
