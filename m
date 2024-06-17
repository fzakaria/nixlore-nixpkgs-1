From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castopod: 1.11.0 -> 2.0.0-next.1
Date: Mon, 17 Jun 2024 01:34:12 +0000
Message-ID: <320407.patch.49b8f3ff3cab@nixpkgs.nixlore.dev>
In-Reply-To: <320407@nixpkgs.nixlore.dev>
References: <320407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320407/commits/49b8f3ff3cab0f7fe5a6a4859aae76cc35adc823
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castopod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/castopod/package.nix b/pkgs/by-name/ca/castopod/package.nix
index 72bc5d402557..7e312d6ec537 100644
--- a/pkgs/by-name/ca/castopod/package.nix
+++ b/pkgs/by-name/ca/castopod/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation {
   pname = "castopod";
-  version = "1.11.0";
+  version = "2.0.0-next.1";
 
   src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/0f1fbf6eb849b208e26b53d930b9e22f/castopod-1.11.0.tar.gz";
-    sha256 = "09l4q8v809jnvgx9vpa1fyjhgqdbbrwkyk591kx5k1gg935rmgnx";
+    url = "https://code.castopod.org/adaures/castopod/uploads/a5f2f66c8c9f8be80c66a7f9a3e831b9/castopod-2.0.0-next.1.tar.gz";
+    sha256 = "1ib8kfx90g0qayarn9cazsw1p4zhsnlmwx0y1z0wh22sjfxnhwa6";
   };
 
   dontBuild = true;
