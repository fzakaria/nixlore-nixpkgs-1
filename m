From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castopod: 1.6.4 -> 1.8.2
Date: Sat, 06 Jan 2024 11:20:02 +0000
Message-ID: <279144.patch.1455aee4fe25@nixpkgs.nixlore.dev>
In-Reply-To: <279144@nixpkgs.nixlore.dev>
References: <279144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279144/commits/1455aee4fe254c714f610ebc9c39c1e3222c12f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/castopod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/castopod/default.nix b/pkgs/applications/audio/castopod/default.nix
index 9d9f83e2ecce..0f0aed598f95 100644
--- a/pkgs/applications/audio/castopod/default.nix
+++ b/pkgs/applications/audio/castopod/default.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation {
   pname = "castopod";
-  version = "1.6.4";
+  version = "1.8.2";
 
   src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/ce56d4f149242f12bedd20f9a2b0916d/castopod-1.6.4.tar.gz";
-    sha256 = "080jj91yxbn3xsbs0sywzwa2f5in9bp9qi2zwqcfqpaxlq9ga62v";
+    url = "https://code.castopod.org/adaures/castopod/uploads/baeab9e4a5c1e10e2f82a3d77087d682/castopod-1.8.2.tar.gz";
+    sha256 = "0z1agach7ch301inr5wbr3r38lxkvfyij4nzfmfyzyc8h9vrb1xw";
   };
 
   dontBuild = true;
