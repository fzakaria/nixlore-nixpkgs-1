From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.lo: 0.2.0 -> 0.2.0-unstable-2024-07-24
Date: Mon, 20 Jan 2025 21:47:39 +0000
Message-ID: <375385.patch.3e4b255d320c@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385/commits/3e4b255d320c8b0d294dd39d4ac328764798390b
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
index 083de69b36cc..258ff3895d45 100644
--- a/pkgs/development/ocaml-modules/lo/default.nix
+++ b/pkgs/development/ocaml-modules/lo/default.nix
@@ -8,15 +8,15 @@
 
 buildDunePackage rec {
   pname = "lo";
-  version = "0.2.0";
+  version = "0.2.0-unstable-2024-07-24";
 
   minimalOCamlVersion = "4.06";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-lo";
-    rev = "v${version}";
-    sha256 = "0mi8h6f6syxjkxz493l5c3l270pvxx33pz0k3v5465wqjsnppar2";
+    rev = "0b43bdf113c7e2c27d55c6a5f81f2fa4b30b5454";
+    sha256 = "sha256-5LjhxwwE0mDZH7hcStzpV68QP2E84k1vL9e5UezeKIE=";
   };
 
   buildInputs = [ dune-configurator ];
