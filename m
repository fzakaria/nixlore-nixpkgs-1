From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: pin icu to 7.5
Date: Wed, 19 Feb 2025 12:26:02 +0000
Message-ID: <383369.patch.dcd3f71dc763@nixpkgs.nixlore.dev>
In-Reply-To: <383369@nixpkgs.nixlore.dev>
References: <383369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383369/commits/dcd3f71dc763a695ba936ef1eec625a97f2e3539
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 775c82585cc4..45005c77bebb 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -9,7 +9,7 @@
   meson,
   ninja,
   pkg-config,
-  icu,
+  icu75,
   pango,
   inih,
   withWindowSystem ? null,
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       cmocka
-      icu
+      icu75
       libxkbcommon
       pango
       inih
