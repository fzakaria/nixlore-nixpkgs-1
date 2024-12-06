From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwbasic: 3.20 -> 3.30
Date: Fri, 06 Dec 2024 07:50:12 +0000
Message-ID: <362333.patch.9a98ab0570c3@nixpkgs.nixlore.dev>
In-Reply-To: <362333@nixpkgs.nixlore.dev>
References: <362333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362333/commits/9a98ab0570c3b6d785be010be0dfde83d71532fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bwbasic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bw/bwbasic/package.nix b/pkgs/by-name/bw/bwbasic/package.nix
index 7265a5165d9e..6f5d2d25d739 100644
--- a/pkgs/by-name/bw/bwbasic/package.nix
+++ b/pkgs/by-name/bw/bwbasic/package.nix
@@ -8,11 +8,11 @@
 
 gccStdenv.mkDerivation (finalAttrs: {
   pname = "bwbasic";
-  version = "3.20";
+  version = "3.30";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/bwbasic/bwbasic/version%20${finalAttrs.version}/bwbasic-${finalAttrs.version}.zip";
-    hash = "sha256-7hju+rftka0a1QzKsz6wOMSr11NZXhmYKJCGfygjOfE=";
+    hash = "sha256-Cab8/DvYjw6K8c46ZTJImISa0vJt5UeFDB+ZTSVfkGQ=";
   };
 
   nativeBuildInputs = [
