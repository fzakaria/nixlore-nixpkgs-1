From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: 1.27.0 -> 1.29.0
Date: Wed, 01 May 2024 16:30:39 +0000
Message-ID: <308322.patch.85f8cedef047@nixpkgs.nixlore.dev>
In-Reply-To: <308322@nixpkgs.nixlore.dev>
References: <308322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308322/commits/85f8cedef04769ad817dda2163c4aa64a6909dde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/c-ares/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
index 87b86036cff2..28ad2bfcf66d 100644
--- a/pkgs/development/libraries/c-ares/default.nix
+++ b/pkgs/development/libraries/c-ares/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "c-ares";
-  version = "1.27.0";
+  version = "1.29.0";
 
   src = fetchurl {
     url = "https://c-ares.org/download/${pname}-${version}.tar.gz";
-    hash = "sha256-CnK+ZpWZVcQ+KvL70DQY6Cor1UZGBOyaYhR+N6zrQgs=";
+    hash = "sha256-C4n6QluCXEx7xwhJTzdK5pNA5NH9xkUjvbsnUL/ALqc=";
   };
 
   outputs = [ "out" "dev" "man" ];
