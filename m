From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castopod: 1.6.4 -> 1.7.3
Date: Sun, 31 Dec 2023 08:15:48 +0000
Message-ID: <277866.patch.c55979fb06e3@nixpkgs.nixlore.dev>
In-Reply-To: <277866@nixpkgs.nixlore.dev>
References: <277866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277866/commits/c55979fb06e3102ba03e0f29b64c5b3230b7f40a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/castopod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/castopod/default.nix b/pkgs/applications/audio/castopod/default.nix
index 9d9f83e2ecce..19f9156b30e4 100644
--- a/pkgs/applications/audio/castopod/default.nix
+++ b/pkgs/applications/audio/castopod/default.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation {
   pname = "castopod";
-  version = "1.6.4";
+  version = "1.7.3";
 
   src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/ce56d4f149242f12bedd20f9a2b0916d/castopod-1.6.4.tar.gz";
-    sha256 = "080jj91yxbn3xsbs0sywzwa2f5in9bp9qi2zwqcfqpaxlq9ga62v";
+    url = "https://code.castopod.org/adaures/castopod/uploads/4d24d88d66b13644148ce23ebf068707/castopod-1.7.3.tar.gz";
+    sha256 = "0f95675qnmzi9g7ya71fl03s24ac0d3wplfrh75j9357j4h9ahfk";
   };
 
   dontBuild = true;
