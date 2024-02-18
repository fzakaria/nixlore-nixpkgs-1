From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu73: use buildPackages.icu73 for nativeBuildRoot
Date: Sun, 18 Feb 2024 17:05:44 +0000
Message-ID: <289782.patch.1b4fc53b080e@nixpkgs.nixlore.dev>
In-Reply-To: <289782@nixpkgs.nixlore.dev>
References: <289782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289782/commits/1b4fc53b080e7549b26bd9df03a666d65bff5cbb
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 330693bee7e6..7d03c983d201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21994,7 +21994,7 @@ with pkgs;
     nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
   });
   icu73 = callPackage ../development/libraries/icu/73.nix ({
-    nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
+    nativeBuildRoot = buildPackages.icu73.override { buildRootOnly = true; };
   });
 
   icu = icu73;
