From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.amneziawg: 1.0.20240711 -> 1.0.20241112
Date: Sun, 02 Mar 2025 12:20:51 +0000
Message-ID: <386367.patch.3f7bf4f7f645@nixpkgs.nixlore.dev>
In-Reply-To: <386367@nixpkgs.nixlore.dev>
References: <386367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386367/commits/3f7bf4f7f6451398921225d8f875a3e879da8c94
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/amneziawg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index 1f60be0fb0fb..44d6dacd39b6 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "1.0.20240711";
+  version = "1.0.20241112";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WOcBTxetVz2Sr62c+2aGNyohG2ydi+R+az+4qHbKprI=";
+    hash = "sha256-Zi70d1l13kLLOSZj4fiq5urijFDPsFDbWT9tcFn34Cc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
