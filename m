From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun: 2.3.0 -> 1.97.14
Date: Tue, 27 Aug 2024 09:25:52 +0000
Message-ID: <337671.patch.1e9a6def7cc0@nixpkgs.nixlore.dev>
In-Reply-To: <337671@nixpkgs.nixlore.dev>
References: <337671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337671/commits/1e9a6def7cc08cbc8c2e57bb44e8648e6602bfc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/n98-magerun/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/n98-magerun/default.nix b/pkgs/development/tools/misc/n98-magerun/default.nix
index c52fd68473b1..6aa101f9f83e 100644
--- a/pkgs/development/tools/misc/n98-magerun/default.nix
+++ b/pkgs/development/tools/misc/n98-magerun/default.nix
@@ -5,16 +5,16 @@
 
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
