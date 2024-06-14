From: "Gabriel Hondet" <koizel@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pratter: 2.0.0 -> 3.0.1
Date: Fri, 14 Jun 2024 19:53:30 +0000
Message-ID: <319889.patch.9688fa6ba301@nixpkgs.nixlore.dev>
In-Reply-To: <319889@nixpkgs.nixlore.dev>
References: <319889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319889/commits/9688fa6ba3012a72c27469ec33013f1cbec216a0
X-GitHub-Login: gabrielhdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release https://github.com/gabrielhdt/pratter/releases/tag/3.0.1
---
 pkgs/development/ocaml-modules/pratter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pratter/default.nix b/pkgs/development/ocaml-modules/pratter/default.nix
index efd2fc6639c2..16f8430874f3 100644
--- a/pkgs/development/ocaml-modules/pratter/default.nix
+++ b/pkgs/development/ocaml-modules/pratter/default.nix
@@ -8,7 +8,7 @@
 }:
 
 buildDunePackage rec {
-  version = "2.0.0";
+  version = "3.0.1";
   pname = "pratter";
 
   minimalOCamlVersion = "4.08";
@@ -18,7 +18,7 @@ buildDunePackage rec {
     owner = "gabrielhdt";
     repo = "pratter";
     rev = version;
-    hash = "sha256-QEq8Zt2pfsRT04Zd+ugGKcHdzkqYcDDUg/iAFMMDdEE=";
+    hash = "sha256-lQUTLSkGep98mOj12SXNGd4A5W+4Zx7W6G8fySjXNro=";
   };
 
   propagatedBuildInputs = [ camlp-streams ];
