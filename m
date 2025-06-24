From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spot-automata: 2.14.1 -> 2.14.2
Date: Tue, 24 Jun 2025 20:08:31 +0000
Message-ID: <419673.patch.c4204c8a31b6@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673/commits/c4204c8a31b6b2d08996b9ece37c46413dc4ecb7
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spot-automata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spot-automata/package.nix b/pkgs/by-name/sp/spot-automata/package.nix
index 5290cea6a8d3..b9e0b8576ace 100644
--- a/pkgs/by-name/sp/spot-automata/package.nix
+++ b/pkgs/by-name/sp/spot-automata/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spot-automata";
-  version = "2.14.1";
+  version = "2.14.2";
 
   src = fetchurl {
     url = "https://www.lrde.epita.fr/dload/spot/spot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Jd+KavTkuzrmdRWsmOPTfEMDpoLjOqpm5y10s5RZpTA=";
+    hash = "sha256-pRQqqbE7NiPNnB8JtIVUL4zeo+Ci/GEW7qNusPwZrxk=";
   };
 
   buildInputs = [ python3 ];
