From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun: 2.3.0 -> 1.97.14
Date: Thu, 02 Jan 2025 14:38:01 +0000
Message-ID: <370255.patch.86280c08ba2d@nixpkgs.nixlore.dev>
In-Reply-To: <370255@nixpkgs.nixlore.dev>
References: <370255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370255/commits/86280c08ba2d21485e5ac698b37c37c4a1d89b20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n9/n98-magerun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n9/n98-magerun/package.nix b/pkgs/by-name/n9/n98-magerun/package.nix
index 2aadbf8a837b..68ba609f506d 100644
--- a/pkgs/by-name/n9/n98-magerun/package.nix
+++ b/pkgs/by-name/n9/n98-magerun/package.nix
@@ -6,16 +6,16 @@
 
 php81.buildComposerProject (finalAttrs: {
   pname = "n98-magerun";
-  version = "2.3.0";
+  version = "1.97.14";
 
   src = fetchFromGitHub {
     owner = "netz98";
     repo = "n98-magerun";
     rev = finalAttrs.version;
-    hash = "sha256-/RffdYgl2cs8mlq4vHtzUZ6j0viV8Ot/cB/cB1dstFM=";
+    hash = "sha256-Rs+TPHGaD8QAES1vOsQNlvflT8ng5lagQ+KmubtOgvA=";
   };
 
-  vendorHash = "sha256-n608AY6AQdVuN3hfVQk02vJQ6hl/0+4LVBOsBL5o3+8=";
+  vendorHash = "sha256-lTpHWaox/5XIeWkNrYwG+V+KRPeEkQVbl+TLoi2ECNI=";
 
   meta = {
     changelog = "https://magerun.net/category/magerun/";
