From: "Pankaj Raghav" <p.raghav@samsung.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: 6.4.0 -> 6.6.0
Date: Wed, 14 Feb 2024 13:03:49 +0000
Message-ID: <288783.patch.35a46fe0c47d@nixpkgs.nixlore.dev>
In-Reply-To: <288783@nixpkgs.nixlore.dev>
References: <288783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288783/commits/35a46fe0c47d5b1e0ad0dcb6e7f378593f2006cd
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://lore.kernel.org/linux-xfs/2kvbqcrcqpwdjkze3tcjie64x65yn5eli5o7cogkohoy5433g6@6wxhgi2qsyc5/
---
 pkgs/tools/filesystems/xfsprogs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
index c8c80e5ff777..ed37898d7198 100644
--- a/pkgs/tools/filesystems/xfsprogs/default.nix
+++ b/pkgs/tools/filesystems/xfsprogs/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xfsprogs";
-  version = "6.4.0";
+  version = "6.6.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/fs/xfs/xfsprogs/${pname}-${version}.tar.xz";
-    hash = "sha256-wxhoQYv79Jo6nEf8cM3/3p2W9P8AUb0EoIgeZlRkgQQ=";
+    hash = "sha256-UMovRnbfj6tMtMPvPdUS1VUeaETUCmWjHVuOA1k9It8=";
   };
 
   outputs = [ "bin" "dev" "out" "doc" ];
