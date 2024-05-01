From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] c-ares: 1.27.0 -> 1.28.1
Date: Wed, 01 May 2024 18:34:07 +0000
Message-ID: <308338.patch.346e28f1d35c@nixpkgs.nixlore.dev>
In-Reply-To: <308338@nixpkgs.nixlore.dev>
References: <308338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308338/commits/346e28f1d35c1f4826c436357799add2091bf955
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-ares/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-ares/package.nix b/pkgs/by-name/c-/c-ares/package.nix
index ad3750ae5bb4..1f977963007b 100644
--- a/pkgs/by-name/c-/c-ares/package.nix
+++ b/pkgs/by-name/c-/c-ares/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-ares";
-  version = "1.27.0";
+  version = "1.28.1";
 
   src = fetchurl {
     url = "https://c-ares.org/download/c-ares-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CnK+ZpWZVcQ+KvL70DQY6Cor1UZGBOyaYhR+N6zrQgs=";
+    hash = "sha256-Z1pp/FTdv0LmgwvGce62zYnuykOCjrQTJD/SwKdggJ0=";
   };
 
   nativeBuildInputs = lib.optionals withCMake [ cmake ];
