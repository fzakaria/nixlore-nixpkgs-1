From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] seppo: 0-unstable-2025-06-03 -> 0-unstable-2025-07-06
Date: Mon, 07 Jul 2025 10:05:45 +0000
Message-ID: <423163.patch.12b4d52e8b86@nixpkgs.nixlore.dev>
In-Reply-To: <423163@nixpkgs.nixlore.dev>
References: <423163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423163/commits/12b4d52e8b86c3bbf749f7d5c5c7ed2eee354846
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seppo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
index 3b156796f881..ed7253426908 100644
--- a/pkgs/by-name/se/seppo/package.nix
+++ b/pkgs/by-name/se/seppo/package.nix
@@ -13,14 +13,14 @@ in
 
 ocamlPackages.buildDunePackage {
   pname = "seppo";
-  version = "0-unstable-2025-06-03";
+  version = "0-unstable-2025-07-06";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "seppo";
     repo = "seppo";
-    rev = "33ae3e9f61d596fb91d3ab1a91fc26ae80981a93";
-    hash = "sha256-tOIIfYBLcZqQzoPxAVkE8RGX0sugUmDGpxIhIZ5Wy+w=";
+    rev = "500f712be07076f70341f423e883ade576ee708c";
+    hash = "sha256-wq2QPIJ3+/udzY8TvkSyMwqTL0RnKk0nKkQ/3sd/FKQ=";
   };
 
   # Provide git sha to avoid git dependency
