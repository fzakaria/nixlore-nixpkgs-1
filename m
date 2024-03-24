From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvlens: 0.7.0 -> 0.8.0
Date: Sun, 24 Mar 2024 13:58:19 +0000
Message-ID: <298636.patch.73d3fcb7e2c9@nixpkgs.nixlore.dev>
In-Reply-To: <298636@nixpkgs.nixlore.dev>
References: <298636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298636/commits/73d3fcb7e2c9fed29eac2f7d5b982c77634cbca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvlens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
index 7781896d8d76..a4269a122674 100644
--- a/pkgs/by-name/cs/csvlens/package.nix
+++ b/pkgs/by-name/cs/csvlens/package.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "csvlens";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "YS-L";
     repo = "csvlens";
     rev = "refs/tags/v${version}";
-    hash = "sha256-b8SuXx1uN9lBrCoEDLeudZwylHu+f2i/PQkfHA56YlE=";
+    hash = "sha256-gsZayPKwqgqKpJyLQT04cOdPqdjzFWbF/C9CQnIZ9OA=";
   };
 
-  cargoHash = "sha256-SPUEK+8rLXBR8cdxN3qUajvN6PxbAZX2i7vYcyMzqyw=";
+  cargoHash = "sha256-MG0rVPdbZ4OCLTHwKKTNIk1Hr61lXOBx7bpjd7VT8+c=";
 
   meta = with lib; {
     description = "Command line csv viewer";
