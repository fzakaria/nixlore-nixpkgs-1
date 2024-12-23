From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.junit_alcotest: 2.0.2 -> 2.3.0
Date: Mon, 23 Dec 2024 02:21:15 +0000
Message-ID: <367527.patch.4ae65d994f94@nixpkgs.nixlore.dev>
In-Reply-To: <367527@nixpkgs.nixlore.dev>
References: <367527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367527/commits/4ae65d994f941d5acef8ece570d791af93a1aa0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/junit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
index e615c40d9a58..8bedb3076853 100644
--- a/pkgs/development/ocaml-modules/junit/default.nix
+++ b/pkgs/development/ocaml-modules/junit/default.nix
@@ -8,11 +8,11 @@
 
 buildDunePackage (rec {
   pname = "junit";
-  version = "2.0.2";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/Khady/ocaml-junit/releases/download/${version}/junit-${version}.tbz";
-    sha256 = "00bbx5j8vsy9fqbc04xa3lsalaxicirmbczr65bllfk1afv43agx";
+    sha256 = "sha256-j+4lfuQEWq8z8ik/zfA5phWqv8km+tGEzqG/63cbhTM=";
   };
 
   propagatedBuildInputs = [
