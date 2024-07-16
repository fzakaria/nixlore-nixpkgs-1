From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spglib: fix hash
Date: Tue, 16 Jul 2024 19:45:21 +0000
Message-ID: <327727.patch.3a7f40f8c833@nixpkgs.nixlore.dev>
In-Reply-To: <327727@nixpkgs.nixlore.dev>
References: <327727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327727/commits/3a7f40f8c8338a4df2e759e09f6042a4dd325cd8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spglib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
index 613c5ffa5eed..1d3f8b489f21 100644
--- a/pkgs/development/libraries/spglib/default.nix
+++ b/pkgs/development/libraries/spglib/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "spglib";
     repo = "spglib";
     rev = "v${version}";
-    hash = "sha256-nooN4skbhEoUD+YuBtdI7TJq7PIdH9EN5dYAheILp5w=";
+    hash = "sha256-/PG+ewlxIyf5Au2kVvsAYCfGZgUOOEpA1uATu15ut+M=";
   };
 
   nativeBuildInputs = [ cmake gfortran gtest ];
