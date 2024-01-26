From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castopod: 1.6.4 -> 1.9.0
Date: Fri, 26 Jan 2024 11:53:11 +0000
Message-ID: <283986.patch.06e5c760a8f4@nixpkgs.nixlore.dev>
In-Reply-To: <283986@nixpkgs.nixlore.dev>
References: <283986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283986/commits/06e5c760a8f4d4b2a12e00015531aa7575c44ae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/castopod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/castopod/default.nix b/pkgs/applications/audio/castopod/default.nix
index 9d9f83e2ecce..13f8f02995e8 100644
--- a/pkgs/applications/audio/castopod/default.nix
+++ b/pkgs/applications/audio/castopod/default.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation {
   pname = "castopod";
-  version = "1.6.4";
+  version = "1.9.0";
 
   src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/ce56d4f149242f12bedd20f9a2b0916d/castopod-1.6.4.tar.gz";
-    sha256 = "080jj91yxbn3xsbs0sywzwa2f5in9bp9qi2zwqcfqpaxlq9ga62v";
+    url = "https://code.castopod.org/adaures/castopod/uploads/6f759741a142af76f77705ec66ac2702/castopod-1.9.0.tar.gz";
+    sha256 = "1wxl8c0qg7sillcjbjsgcsfg09vx2x0cjaz5l6rr54bnnacrfgzf";
   };
 
   dontBuild = true;
