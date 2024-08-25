From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] morgen: electron_28 -> electron_29
Date: Sun, 25 Aug 2024 19:40:58 +0000
Message-ID: <337320.patch.ed32d0ab1003@nixpkgs.nixlore.dev>
In-Reply-To: <337320@nixpkgs.nixlore.dev>
References: <337320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337320/commits/ed32d0ab100308107975288533eb42c818a1bbe3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 286beb5f80e10bfc4e2acf81c1a5596236b0b635)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f54fce79166d..67abe98a43af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10663,7 +10663,7 @@ with pkgs;
   mole = callPackage ../tools/networking/mole { };
 
   morgen = callPackage ../applications/office/morgen {
-    electron = electron_28;
+    electron = electron_29;
   };
 
   mosh = callPackage ../tools/networking/mosh { };
