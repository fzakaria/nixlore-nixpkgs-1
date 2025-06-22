From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_pcre: 8.0.3 -> 8.0.4
Date: Sun, 22 Jun 2025 22:16:37 +0000
Message-ID: <419109.patch.1400a718678f@nixpkgs.nixlore.dev>
In-Reply-To: <419109@nixpkgs.nixlore.dev>
References: <419109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419109/commits/1400a718678fe9eb28bae99b3871993478027a4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pcre/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index 3524446c5cb1..ec1527ceb20d 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "pcre";
-  version = "8.0.3";
+  version = "8.0.4";
 
   useDune2 = true;
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/mmottl/pcre-ocaml/releases/download/${version}/pcre-${version}.tbz";
-    sha256 = "sha256-FIgCeBEAHKz7/6bNsUoqbH2c3eMq62gphVdEa+kNf3k=";
+    sha256 = "sha256-CIoy3Co4YnVZ5AkEjkUarqV0u08ZAqU0IQsaL1SnuCA=";
   };
 
   buildInputs = [ dune-configurator ];
