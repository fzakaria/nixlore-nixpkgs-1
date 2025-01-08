From: "Boris Pruessmann" <boris@pruessmann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpc: added darwin as supported platform
Date: Wed, 08 Jan 2025 12:58:32 +0000
Message-ID: <372125.patch.b9813790910a@nixpkgs.nixlore.dev>
In-Reply-To: <372125@nixpkgs.nixlore.dev>
References: <372125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372125/commits/b9813790910afb80ba8c3eb5c75574283f330b21
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index 9727352387b4..25876498160a 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -53,6 +53,6 @@ rustPlatform.buildRustPackage rec {
       bloxx12
     ];
     mainProgram = "rmpc";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
