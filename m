From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 25 Apr 2025 13:09:21 +0000
Message-ID: <401753.patch.e09e290a8bba@nixpkgs.nixlore.dev>
In-Reply-To: <401753@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753/commits/e09e290a8bbac7fefa15375d2fa28834fe123c87
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-utils/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index 6ce8d479f672..7e4b71e41a19 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -5,7 +5,7 @@
 
   # nativeBuildInputs
   cmake,
-  gz-cmake,
+  gz-cmake, # currently, gz-utils is dependent on gz-cmake
   doxygen,
   graphviz,
 
