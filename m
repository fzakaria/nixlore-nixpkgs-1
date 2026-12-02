From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmocka: 2.0.2 -> 2.0.5
Date: Wed, 02 Dec 2026 00:36:12 +0000
Message-ID: <596357.patch.8dfd071febc9@nixpkgs.nixlore.dev>
In-Reply-To: <596357@nixpkgs.nixlore.dev>
References: <596357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596357/commits/8dfd071febc9bc3b987f61fe7a8f8242d569a523
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmocka/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index f2e4e6a38955..4f766666ffd9 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cmocka";
-  version = "2.0.2";
+  version = "2.0.5";
 
   src = fetchurl {
     url = "https://cmocka.org/files/${lib.versions.majorMinor finalAttrs.version}/cmocka-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OfkvNmvfPxoCr02nW0pcUt9sn35zbH1l3hMoP58O9BY=";
+    hash = "sha256-hDA9k8/zFlSlLetQCyWT2sGIq9RCC6+pz37TRmcDaME=";
   };
 
   patches = [
