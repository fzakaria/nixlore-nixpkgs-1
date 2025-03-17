From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares: 3.3.13 -> 3.3.14
Date: Mon, 17 Mar 2025 18:26:03 +0000
Message-ID: <390727.patch.2bb34558ede6@nixpkgs.nixlore.dev>
In-Reply-To: <390727@nixpkgs.nixlore.dev>
References: <390727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390727/commits/2bb34558ede625a5bd8e487cf6d808e57ce85188
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/calamares/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index f71cd8711d66..8c3f5cf0a787 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -9,12 +9,12 @@
 
 mkDerivation rec {
   pname = "calamares";
-  version = "3.3.13";
+  version = "3.3.14";
 
   # release including submodule
   src = fetchurl {
     url = "https://github.com/calamares/calamares/releases/download/v${version}/calamares-${version}.tar.gz";
-    sha256 = "sha256-5Jz32JTgK6BImM0HcMtXi04k39CAirdmC/lbskVmSNQ=";
+    sha256 = "sha256-VUf4DbBn3qkjrmk7pruI6ysu6sHaPr7EL85FPjHCkMA=";
   };
 
   # On major changes, or when otherwise required, you *must* :
