From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] so: remove mredaelli from meta.maintainers
Date: Fri, 23 Aug 2024 21:36:19 +0000
Message-ID: <336874.patch.3fafb7e30641@nixpkgs.nixlore.dev>
In-Reply-To: <336874@nixpkgs.nixlore.dev>
References: <336874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336874/commits/3fafb7e306415c69a92431ee50d6ef2dcf691c73
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is inactive.
---
 pkgs/by-name/so/so/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index 1cdc4dc6efa9..67eaaefdea97 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -22,10 +22,11 @@ rustPlatform.buildRustPackage rec {
   ];
 
   meta = with lib; {
+  meta = {
     description = "TUI interface to the StackExchange network";
     mainProgram = "so";
     homepage = "https://github.com/samtay/so";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mredaelli ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
   };
 }
