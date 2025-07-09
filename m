From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.qcheck-core: 0.27 -> 0.91
Date: Wed, 09 Jul 2025 22:18:50 +0000
Message-ID: <423906.patch.82dea5682af0@nixpkgs.nixlore.dev>
In-Reply-To: <423906@nixpkgs.nixlore.dev>
References: <423906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423906/commits/82dea5682af0b64a8fe55f63970e5fc823633068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/qcheck/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/qcheck/core.nix b/pkgs/development/ocaml-modules/qcheck/core.nix
index f80eff860259..19f8c8cf9ac5 100644
--- a/pkgs/development/ocaml-modules/qcheck/core.nix
+++ b/pkgs/development/ocaml-modules/qcheck/core.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "qcheck-core";
-  version = "0.27";
+  version = "0.91";
 
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = "qcheck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UfBfFVSvDeVPUakj2GQCRy5G5IZBxrgdceYtj+VAYbg=";
+    hash = "sha256-ToF+bRbiq1P5YaGOKiW//onJDhxaxmnaz9/JbJ82OWM=";
   };
 
   doCheck = true;
