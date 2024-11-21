From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kid3: 3.9.5 -> 3.9.6
Date: Thu, 21 Nov 2024 09:57:39 +0000
Message-ID: <357846.patch.ef1aab32c9f6@nixpkgs.nixlore.dev>
In-Reply-To: <357846@nixpkgs.nixlore.dev>
References: <357846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357846/commits/ef1aab32c9f6b507bff113ca142695b8e6191a58
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kid3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index 8403db5c9f3f..7f314d6bb2e3 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -42,11 +42,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kid3";
-  version = "3.9.5";
+  version = "3.9.6";
 
   src = fetchurl {
     url = "mirror://kde/stable/kid3/${finalAttrs.version}/kid3-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pCT+3eNcF247RDNEIqrUOEhBh3LaAgdR0A0IdOXOgUU=";
+    hash = "sha256-zyf/zENpyZQNp7/BL9EN+9pSa4GH5bYmYqvoBp/CbCc=";
   };
 
   nativeBuildInputs = [
