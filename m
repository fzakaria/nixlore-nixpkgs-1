From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nxengine-evo.assets: 2.6.4 -> 2.6.5-1
Date: Mon, 05 Feb 2024 21:45:08 +0000
Message-ID: <286570.patch.975963c68fea@nixpkgs.nixlore.dev>
In-Reply-To: <286570@nixpkgs.nixlore.dev>
References: <286570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286570/commits/975963c68fea8ec0c0730583dd2bca93bb752765
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxengine-evo/assets.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxengine-evo/assets.nix b/pkgs/by-name/nx/nxengine-evo/assets.nix
index 70fb1b32759f..96c2e5f1e70b 100644
--- a/pkgs/by-name/nx/nxengine-evo/assets.nix
+++ b/pkgs/by-name/nx/nxengine-evo/assets.nix
@@ -5,11 +5,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nxengine-assets";
-  version = "2.6.4";
+  version = "2.6.5-1";
 
   src = fetchzip {
-    url = "https://github.com/nxengine/nxengine-evo/releases/download/v${finalAttrs.version}/NXEngine-v${finalAttrs.version}-Linux.tar.xz";
-    hash = "sha256-vBbbX6yBZ5CwdkxzO9Z/DjY1IMnKGKYNx6jzAgYUjcM=";
+    url = "https://github.com/nxengine/nxengine-evo/releases/download/v${finalAttrs.version}/NXEngine-Evo-v${finalAttrs.version}-Win64.zip";
+    hash = "sha256-+PjjhJYL1yk67QJ7ixfpCRg1coQnSPpXDUIwsqp9aIM=";
   };
 
   dontConfigure = true;
