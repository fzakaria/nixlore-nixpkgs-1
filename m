From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.magic: 0.7.3 -> 0.7.4, remove myself from maintainer
Date: Mon, 20 Jan 2025 21:47:43 +0000
Message-ID: <375385.patch.ef3ccc894dda@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385/commits/ef3ccc894ddae43cb3618d02222a700856f075c3
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/magic/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/magic/default.nix b/pkgs/development/ocaml-modules/magic/default.nix
index a6bd0eb2a033..da5415453fc9 100644
--- a/pkgs/development/ocaml-modules/magic/default.nix
+++ b/pkgs/development/ocaml-modules/magic/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "magic";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "Chris00";
     repo = "ocaml-magic";
-    rev = "510c473d222a3d3d900b8ae1892d13e0d49d08be"; # no tags in repo
-    sha256 = "0qks3v51xvzxhidai414mbszxhcl8wg8g7zxd04qi260433g77yg";
+    tag = "v${version}";
+    sha256 = "sha256-rsBMx68UDqmVVsyeZCxIS97A/0JCBM/JOgh60ly1uSs=";
   };
 
   createFindlibDestdir = true;
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Chris00/ocaml-magic";
     description = "Bindings for libmagic";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ dandellion ];
+    maintainers = with maintainers; [ ];
   };
 }
