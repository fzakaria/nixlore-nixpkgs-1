From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp: 0.8.1 -> 0.9.1
Date: Mon, 24 Mar 2025 05:53:46 +0000
Message-ID: <392635.patch.3e838be5032a@nixpkgs.nixlore.dev>
In-Reply-To: <392635@nixpkgs.nixlore.dev>
References: <392635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392635/commits/3e838be5032af86b40386962d101cd2049775a61
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index 7fbe017161a5..493ac86df3ec 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -23,14 +23,14 @@
 
 stdenv.mkDerivation rec {
   pname = "warp";
-  version = "0.8.1";
+  version = "0.9.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "warp";
     rev = "v${version}";
-    hash = "sha256-RmihaFv+U11CAa5ax53WzpwYJ2PFOrhYt4w2iboW4m8=";
+    hash = "sha256-RX2AU4Gves5PxaENXrXL+cDeCaVMAIPqt68zxFSMGPQ=";
   };
 
   postPatch = ''
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-w3gQhyRpma+aJY7IC9Vb3FdIECHZBJoSjiPmKpJ2nM8=";
+    hash = "sha256-N2Ga/1OyhIwJA1YVVVHYMrQ+Z/u/0FKHIJNXIG6nciQ=";
   };
 
   nativeBuildInputs = [
