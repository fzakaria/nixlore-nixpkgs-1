From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: Drop nds32le toolchain build
Date: Tue, 10 Sep 2024 03:56:51 +0000
Message-ID: <340928.patch.e50f3d92cd72@nixpkgs.nixlore.dev>
In-Reply-To: <340928@nixpkgs.nixlore.dev>
References: <340928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340928/commits/e50f3d92cd726a9fd1bf73892107310ddb5b25aa
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coreboot does not use this toolchain for quite some time anymore. Drop
it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 29e90c031cb7..a7a923a6d484 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -102,7 +102,6 @@ lib.listToAttrs (
     "aarch64"
     "riscv"
     "ppc64"
-    "nds32le"
   ]
 )
 
