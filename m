From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lemurs: add nullcube as maintainer
Date: Fri, 21 Feb 2025 21:41:14 +0000
Message-ID: <384051.patch.3f97c1b253e6@nixpkgs.nixlore.dev>
In-Reply-To: <384051@nixpkgs.nixlore.dev>
References: <384051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384051/commits/3f97c1b253e678f52d1e114963dd984c8d6be61a
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemurs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index f4a8fc3bf30d..491d57b12994 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -40,7 +40,10 @@ rustPlatform.buildRustPackage rec {
       asl20
       mit
     ];
-    maintainers = with maintainers; [ jeremiahs ];
+    maintainers = with maintainers; [
+      jeremiahs
+      nullcube
+    ];
     mainProgram = "lemurs";
   };
 }
