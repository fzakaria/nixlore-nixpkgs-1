From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kando: 1.4.0 -> 1.5.0
Date: Sun, 03 Nov 2024 14:25:51 +0000
Message-ID: <353398.patch.e6b926eec89f@nixpkgs.nixlore.dev>
In-Reply-To: <353398@nixpkgs.nixlore.dev>
References: <353398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353398/commits/e6b926eec89f4406f00c46e6a517daa0c9fad9b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kando/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 5456a4bd8b46..8c2f6b6e08ae 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -30,16 +30,16 @@ let
 in
 buildNpmPackage' rec {
   pname = "kando";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "kando-menu";
     repo = "kando";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JcPTplqrMgDsT0HDTh7liChUWvLqe9gwS51ANM3Wsds=";
+    hash = "sha256-ty08yZpcnm7nlEFentWQuaUyhKZxV7EPhotzzGb/sbI=";
   };
 
-  npmDepsHash = "sha256-13NuhGq5Pv5GSLeXASWxbXZYaUb9KzMgR7y5I7mv+MA=";
+  npmDepsHash = "sha256-S5FQB7Z9BtNp3oEsIrJ8ao37Vh9NBYaaS/OlL3neiOo=";
 
   npmFlags = [ "--ignore-scripts" ];
 
