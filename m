From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint: 0.23.2 -> 0.24.1
Date: Fri, 09 May 2025 00:34:56 +0000
Message-ID: <405423.patch.b541d837f44a@nixpkgs.nixlore.dev>
In-Reply-To: <405423@nixpkgs.nixlore.dev>
References: <405423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405423/commits/b541d837f44a42a1408c97ba08c5564bba541a84
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mint-lang/mint/compare/0.23.2...0.24.1
---
 pkgs/by-name/mi/mint/package.nix | 6 +++---
 pkgs/by-name/mi/mint/shards.nix  | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mint/package.nix b/pkgs/by-name/mi/mint/package.nix
index 17b994f0b53e..b6b98791ac96 100644
--- a/pkgs/by-name/mi/mint/package.nix
+++ b/pkgs/by-name/mi/mint/package.nix
@@ -8,13 +8,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "mint";
-  version = "0.23.2";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "mint-lang";
     repo = "mint";
-    rev = version;
-    hash = "sha256-cPx0/BrD2w7LlH5xO9hKlHndNmVm8jpN7cti5/eZ1m4=";
+    tag = version;
+    hash = "sha256-gMR/FUp/pOC0TQy6ENH3pIxK43hrHEciT17aGqXVKc8=";
   };
 
   format = "shards";
diff --git a/pkgs/by-name/mi/mint/shards.nix b/pkgs/by-name/mi/mint/shards.nix
index 2579fbe3b23f..53ceabfa26dd 100644
--- a/pkgs/by-name/mi/mint/shards.nix
+++ b/pkgs/by-name/mi/mint/shards.nix
@@ -16,8 +16,8 @@
   };
   baked_file_system = {
     url = "https://github.com/schovi/baked_file_system.git";
-    rev = "v0.10.0";
-    sha256 = "10f25sby8ipps5c2jj4j2q30kscgv4g1s5nhdddmldhg9isj0jli";
+    rev = "ea0b659f43d7ce00bde66e8a87eeb4d5a112621b";
+    sha256 = "0zxwmznmh8aazjhlf9j5nxqnij74hb2j4kad48p706bzv3m5bymg";
   };
   dotenv = {
     url = "https://github.com/gdotdesign/cr-dotenv.git";
