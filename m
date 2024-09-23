From: "Tom Wegener" <tom.wegener@allegro-packets.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-c: 1.11.3 -> 1.12.0
Date: Mon, 23 Sep 2024 19:42:44 +0000
Message-ID: <344041.patch.ae9223ad4429@nixpkgs.nixlore.dev>
In-Reply-To: <344041@nixpkgs.nixlore.dev>
References: <344041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344041/commits/ae9223ad4429aafd5e25b305a382671434b203b4
X-GitHub-Login: tom-wegener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/avro-c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/avro-c/default.nix b/pkgs/development/libraries/avro-c/default.nix
index a62d0449b385..53f1d4430cc9 100644
--- a/pkgs/development/libraries/avro-c/default.nix
+++ b/pkgs/development/libraries/avro-c/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "avro-c";
-  version = "1.11.3";
+  version = "1.12.0";
 
   src = fetchurl {
     url = "mirror://apache/avro/avro-${version}/c/avro-c-${version}.tar.gz";
-    sha256 = "sha256-chfKrPt9XzRhF2ZHOmbC4nm8e/rxuimMfwSzsvulc2U=";
+    sha256 = "sha256-dDM9QxB5w113DO9plstN4EBY0Z6BvQuaNjvP04V1A38=";
   };
 
   postPatch = ''
