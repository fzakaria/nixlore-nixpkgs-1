From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: 1.27.0 -> 1.28.0
Date: Sat, 30 Mar 2024 01:25:06 +0000
Message-ID: <300135.patch.9b10c0d2ad2b@nixpkgs.nixlore.dev>
In-Reply-To: <300135@nixpkgs.nixlore.dev>
References: <300135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300135/commits/9b10c0d2ad2bd966ee89abee5b9d9878c20d899b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/c-ares/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
index 87b86036cff2..9faeb159817c 100644
--- a/pkgs/development/libraries/c-ares/default.nix
+++ b/pkgs/development/libraries/c-ares/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "c-ares";
-  version = "1.27.0";
+  version = "1.28.0";
 
   src = fetchurl {
     url = "https://c-ares.org/download/${pname}-${version}.tar.gz";
-    hash = "sha256-CnK+ZpWZVcQ+KvL70DQY6Cor1UZGBOyaYhR+N6zrQgs=";
+    hash = "sha256-PJL+u969/p3qDgNwg/VTV3ReDfNCQ/lmDu2HV9thdDA=";
   };
 
   outputs = [ "out" "dev" "man" ];
