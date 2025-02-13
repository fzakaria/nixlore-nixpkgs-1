From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cglm: 0.9.4 -> 0.9.5
Date: Thu, 13 Feb 2025 13:08:59 +0000
Message-ID: <381747.patch.4cd21f169a48@nixpkgs.nixlore.dev>
In-Reply-To: <381747@nixpkgs.nixlore.dev>
References: <381747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381747/commits/4cd21f169a489a514c98ebab7a7d1bdb413cc7ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cglm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cglm/package.nix b/pkgs/by-name/cg/cglm/package.nix
index 69d05316785a..06b2175ac2ca 100644
--- a/pkgs/by-name/cg/cglm/package.nix
+++ b/pkgs/by-name/cg/cglm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cglm";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "recp";
     repo = "cglm";
     rev = "v${version}";
-    sha256 = "sha256-VQgnc3DSZoY1ounc9fj3Mju52noI0JZ7ck8FqWpEgY8=";
+    sha256 = "sha256-yc8UFKl0q+QZ9helTzrxfZdk7yeRSb3bUVyIL+uRWdQ=";
   };
 
   nativeBuildInputs = [ cmake ];
