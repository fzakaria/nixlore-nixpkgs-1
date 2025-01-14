From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kstars: 3.7.4 -> 3.7.5
Date: Tue, 14 Jan 2025 10:26:43 +0000
Message-ID: <373694.patch.635f5af9506a@nixpkgs.nixlore.dev>
In-Reply-To: <373694@nixpkgs.nixlore.dev>
References: <373694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373694/commits/635f5af9506aaff1f2e47df4375290ccc0484f8f
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kstars/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 77683702d044..69620c4ad5fc 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -53,11 +53,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.7.4";
+  version = "3.7.5";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-WdVsPCwDQWW/NIRehuqk5f8rgtucAbGLSbmwZLMLiHM=";
+    hash = "sha256-L9hyVfdgFlFfM6MyjR4bUa86FHPbVg7xBWPY8YSHUXw=";
   };
 
   nativeBuildInputs = with kdePackages; [
