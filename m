From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.res: 5.0.1 -> 5.0.2
Date: Sun, 27 Oct 2024 15:04:35 +0000
Message-ID: <351682.patch.a816db906e23@nixpkgs.nixlore.dev>
In-Reply-To: <351682@nixpkgs.nixlore.dev>
References: <351682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351682/commits/a816db906e233b1c8a48008105b88fb3e1875725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/res/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/res/default.nix b/pkgs/development/ocaml-modules/res/default.nix
index 779a3c3d8a5f..b7a4edd69f8e 100644
--- a/pkgs/development/ocaml-modules/res/default.nix
+++ b/pkgs/development/ocaml-modules/res/default.nix
@@ -2,13 +2,13 @@
 
 buildDunePackage rec {
   pname = "res";
-  version = "5.0.1";
+  version = "5.0.2";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mmottl/res/releases/download/${version}/res-${version}.tbz";
-    hash = "sha256-rSrDMQBfnbWAr2LuajP3fveOtOwLyRbKPkaTKsnocQ4=";
+    hash = "sha256-hQxRETCYxy7ZHah5cg+XHtH3wCj/ofq1VHxsPHu91FU=";
   };
 
   doCheck = true;
