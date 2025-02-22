From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-hammering: 0-unstable-2024-12-22 -> 0-unstable-2025-02-09
Date: Sat, 22 Feb 2025 00:29:32 +0000
Message-ID: <384086.patch.c59ce2430e25@nixpkgs.nixlore.dev>
In-Reply-To: <384086@nixpkgs.nixlore.dev>
References: <384086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384086/commits/c59ce2430e25e68b0b91fb9dab4c613d09430870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-hammering/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-hammering/package.nix b/pkgs/by-name/ni/nixpkgs-hammering/package.nix
index 4a689578ca22..c6c65590574d 100644
--- a/pkgs/by-name/ni/nixpkgs-hammering/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-hammering/package.nix
@@ -10,13 +10,13 @@
 }:
 
 let
-  version = "0-unstable-2024-12-22";
+  version = "0-unstable-2025-02-09";
 
   src = fetchFromGitHub {
     owner = "jtojnar";
     repo = "nixpkgs-hammering";
-    rev = "56e8d636b3e7188dae2832fc405db2e388be634b";
-    hash = "sha256-hr+BHAmWT/FCLI5zNEHgtKdBbIYgmAydrErRu9RfuuM=";
+    rev = "df77e6533c21737e5976c6fe4a4d81d7dcfc3e0e";
+    hash = "sha256-Nr/4WcBMA/fc9WfNECB/nM85JfT2xwQYwS7Jq6rGKoM=";
   };
 
   meta = with lib; {
