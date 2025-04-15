From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dune_3: 3.18.0 -> 3.18.1
Date: Tue, 15 Apr 2025 22:36:17 +0000
Message-ID: <399008.patch.a4e36435677c@nixpkgs.nixlore.dev>
In-Reply-To: <399008@nixpkgs.nixlore.dev>
References: <399008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399008/commits/a4e36435677cb1adf30538171229ad1748b6ac46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 6c15d463198d..8e518ec9c258 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -15,11 +15,11 @@ else
 
   stdenv.mkDerivation rec {
     pname = "dune";
-    version = "3.18.0";
+    version = "3.18.1";
 
     src = fetchurl {
       url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
-      hash = "sha256-t0UNrq3DeG9tIp8bi+mKPeHY1wF0RtjEOjlAqjfbL/s=";
+      hash = "sha256-X6HjSPDLJO7U7ZPO/w92gGTIcHjOsAj2dW1SG/zu6p4=";
     };
 
     nativeBuildInputs = [
