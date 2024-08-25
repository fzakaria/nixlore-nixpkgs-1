From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.7.0 -> 3.7.2
Date: Sun, 25 Aug 2024 13:10:33 +0000
Message-ID: <337238.patch.8d35d0239abf@nixpkgs.nixlore.dev>
In-Reply-To: <337238@nixpkgs.nixlore.dev>
References: <337238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337238/commits/8d35d0239abfe3b6c5cf38fd543c841a9d80a5ee
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated URL with new format
Release Notes for 3.7.2:
https://knro.blogspot.com/2024/08/kstars-372-released.html
---
 pkgs/applications/science/astronomy/kstars/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
index 863c5b70e021..5f9fe55b9b5f 100644
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ b/pkgs/applications/science/astronomy/kstars/default.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.7.0";
+  version = "3.7.2";
 
   src = fetchurl {
-    url = "mirror://kde/stable/kstars/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-yvN1k0LqUi5Odb34Nk8UP5qoIbFUcvUiyESpoMKmuqg=";
+    url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
+    hash = "sha256-fEu3BGBW5cgrY38zBB3iL0/SRrobEtJVsGNWRNtT40s=";
   };
 
   nativeBuildInputs = [
