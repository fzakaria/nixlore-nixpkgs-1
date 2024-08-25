From: "justanotherariel" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] morgen: electron_29 -> electron_30
Date: Sun, 25 Aug 2024 19:41:02 +0000
Message-ID: <337320.patch.fdd1865a4853@nixpkgs.nixlore.dev>
In-Reply-To: <337320@nixpkgs.nixlore.dev>
References: <337320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337320/commits/fdd1865a4853bcc5f713bb0fe9c34ac5a682e386
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a463f1c60d9e37f34b93a02b713a948c3d833b2)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67abe98a43af..01ad5173c63e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10663,7 +10663,7 @@ with pkgs;
   mole = callPackage ../tools/networking/mole { };
 
   morgen = callPackage ../applications/office/morgen {
-    electron = electron_29;
+    electron = electron_30;
   };
 
   mosh = callPackage ../tools/networking/mosh { };
