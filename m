From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castopod: 1.6.4 -> 1.10.4
Date: Thu, 29 Feb 2024 17:10:59 +0000
Message-ID: <292361.patch.f2e4cce63b1c@nixpkgs.nixlore.dev>
In-Reply-To: <292361@nixpkgs.nixlore.dev>
References: <292361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292361/commits/f2e4cce63b1ce2e200f377f88a5f9e71aaf0b70b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/castopod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/castopod/default.nix b/pkgs/applications/audio/castopod/default.nix
index 9d9f83e2ecce..847bdb6c179c 100644
--- a/pkgs/applications/audio/castopod/default.nix
+++ b/pkgs/applications/audio/castopod/default.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation {
   pname = "castopod";
-  version = "1.6.4";
+  version = "1.10.4";
 
   src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/ce56d4f149242f12bedd20f9a2b0916d/castopod-1.6.4.tar.gz";
-    sha256 = "080jj91yxbn3xsbs0sywzwa2f5in9bp9qi2zwqcfqpaxlq9ga62v";
+    url = "https://code.castopod.org/adaures/castopod/uploads/e38dd17e15576be101305d4a10388649/castopod-1.10.4.tar.gz";
+    sha256 = "1621w99688ak6fxlwx7dnrc2ya8j0z824s5zj20jhjd96a3j3sib";
   };
 
   dontBuild = true;
