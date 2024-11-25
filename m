From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunatask: 2.0.12 -> 2.0.13
Date: Mon, 25 Nov 2024 10:19:14 +0000
Message-ID: <358940.patch.76879e26eb2b@nixpkgs.nixlore.dev>
In-Reply-To: <358940@nixpkgs.nixlore.dev>
References: <358940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358940/commits/76879e26eb2b522d1c673fb205fcf2577e76fafb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lunatask.app/releases/2.0.13
(cherry picked from commit 82912474cbfafce39d84e95f805dd3db1cc79869)
---
 pkgs/by-name/lu/lunatask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 92277537961a..fb328d331b2f 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.0.12";
+  version = "2.0.13";
   pname = "lunatask";
 
   src = fetchurl {
     url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
-    hash = "sha256-z1c3ACIRF8+iIy4ihEWqRDzalHyN5AvOdBxQG9sCXVs=";
+    hash = "sha256-/OIIyl43oItg0XEbhEnB+rPBcY3XuQlurL5Ad+0T3aM=";
   };
 
   appimageContents = appimageTools.extract {
