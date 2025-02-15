From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunatask: 2.0.13 -> 2.0.16
Date: Sat, 15 Feb 2025 14:56:37 +0000
Message-ID: <382330.patch.4fa33393c64c@nixpkgs.nixlore.dev>
In-Reply-To: <382330@nixpkgs.nixlore.dev>
References: <382330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382330/commits/4fa33393c64c5bf7b2b616caa4af78d73bf0a232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunatask/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index fb328d331b2f..1ad77ecf0425 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.0.13";
+  version = "2.0.16";
   pname = "lunatask";
 
   src = fetchurl {
-    url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
-    hash = "sha256-/OIIyl43oItg0XEbhEnB+rPBcY3XuQlurL5Ad+0T3aM=";
+    url = "https://github.com/lunatask/lunatask/releases/download/v${version}/Lunatask-${version}.AppImage";
+    hash = "sha256-W2QeESOPThKgNTWfNWd/N2CHcHZW6fb1KRMu3ZrQGZQ=";
   };
 
   appimageContents = appimageTools.extract {
