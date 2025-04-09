From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrsh: 0-unstable-2025-03-28 -> 0-unstable-2025-04-18
Date: Wed, 09 Apr 2025 20:44:11 +0000
Message-ID: <397481.patch.902ada988a49@nixpkgs.nixlore.dev>
In-Reply-To: <397481@nixpkgs.nixlore.dev>
References: <397481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397481/commits/902ada988a49a79333286df8b8db2f4e02386058
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
index 37c68a6812f6..c514e25ccfe8 100644
--- a/pkgs/by-name/xr/xrsh/package.nix
+++ b/pkgs/by-name/xr/xrsh/package.nix
@@ -10,15 +10,15 @@
 
 stdenv.mkDerivation {
   pname = "xrsh";
-  version = "0-unstable-2025-03-28";
+  version = "0-unstable-2025-04-18";
 
   src = fetchFromGitea {
     fetchSubmodules = true;
     domain = "codeberg.org";
     owner = "xrsh";
     repo = "xrsh";
-    rev = "6eb4feb04ddd4aa96319340921d12b9fdd1bbe59";
-    hash = "sha256-EPrp9tsBDo7A4Si0wV8cup3zOBeMG3em1ePSZwjXUcI=";
+    rev = "f9ca00efb864447ceac94d3e8134a7ed4c41a590";
+    hash = "sha256-2nGG6B+uW2QEdIjg8NXQjtbIQu+1hhOSKeHFQenc6eI=";
   };
 
   dontBuild = true;
