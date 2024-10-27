From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-wenkai: 1.500 -> 1.501
Date: Sun, 27 Oct 2024 16:24:50 +0000
Message-ID: <351696.patch.999e208c4e7d@nixpkgs.nixlore.dev>
In-Reply-To: <351696@nixpkgs.nixlore.dev>
References: <351696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351696/commits/999e208c4e7dfac0f4a9e92347d4807771f72e72
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxgw-wenkai/package.nix b/pkgs/by-name/lx/lxgw-wenkai/package.nix
index 38fea5286a1d..adf23d18e9c6 100644
--- a/pkgs/by-name/lx/lxgw-wenkai/package.nix
+++ b/pkgs/by-name/lx/lxgw-wenkai/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "lxgw-wenkai";
-  version = "1.500";
+  version = "1.501";
 
   src = fetchurl {
     url = "https://github.com/lxgw/LxgwWenKai/releases/download/v${version}/${pname}-v${version}.tar.gz";
-    hash = "sha256-5cQSHrL/kllmsrOSEHDhsiIa3PXpDh5ELrCnVh/9pxI=";
+    hash = "sha256-7BBg6TGJzTVgBHPyzTYGFjXmidvAzOVCWAU11LylmBI=";
   };
 
   installPhase = ''
