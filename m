From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.srt: 0.3.1 -> 0.3.3
Date: Mon, 10 Mar 2025 16:35:24 +0000
Message-ID: <388740.patch.c87f915985b4@nixpkgs.nixlore.dev>
In-Reply-To: <388740@nixpkgs.nixlore.dev>
References: <388740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388740/commits/c87f915985b4de80c065bac3f6de5a6be9599df7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/srt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/srt/default.nix b/pkgs/development/ocaml-modules/srt/default.nix
index 5854e5514285..6cbcf20b1727 100644
--- a/pkgs/development/ocaml-modules/srt/default.nix
+++ b/pkgs/development/ocaml-modules/srt/default.nix
@@ -10,7 +10,7 @@
 
 buildDunePackage rec {
   pname = "srt";
-  version = "0.3.1";
+  version = "0.3.3";
 
   minimalOCamlVersion = "4.12";
 
@@ -18,7 +18,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-srt";
     rev = "v${version}";
-    hash = "sha256-5KBiHNnZ+ukaXLC90ku9PqGUUK6csDY9VqVKeeX6BQ8=";
+    hash = "sha256-FVgOEBPYZz7SQ5c6mLAssDwY1NuXsV3ghP7OyLRd9Kw=";
   };
 
   buildInputs = [ dune-configurator ];
