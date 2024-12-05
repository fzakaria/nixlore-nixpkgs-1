From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwts: 25.09.00 -> 26.01.00
Date: Thu, 05 Dec 2024 22:56:04 +0000
Message-ID: <362231.patch.85f9e4a4b067@nixpkgs.nixlore.dev>
In-Reply-To: <362231@nixpkgs.nixlore.dev>
References: <362231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362231/commits/85f9e4a4b067582cd3fead19a3059802a9e98220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fwts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index 13560cd6a965..ae2bf19207ca 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwts";
-  version = "25.09.00";
+  version = "26.01.00";
 
   src = fetchzip {
     url = "https://fwts.ubuntu.com/release/fwts-V${finalAttrs.version}.tar.gz";
-    hash = "sha256-OJI2O9MptckmGj4rTrh9haIGaXJOO3er59yIorbgSVw=";
+    hash = "sha256-BzAbg7+nctKqwNlmc5oTOJUHxLxibRPQ+SocyNZZoQA=";
     stripRoot = false;
   };
 
