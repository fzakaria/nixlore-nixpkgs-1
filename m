From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.trace: 0.5 -> 0.12
Date: Fri, 15 Mar 2024 10:37:02 +0000
Message-ID: <296123.patch.69dd6370381b@nixpkgs.nixlore.dev>
In-Reply-To: <296123@nixpkgs.nixlore.dev>
References: <296123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296123/commits/69dd6370381b26ad786706d20b9af14ef0fa0633
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/trace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/trace/default.nix b/pkgs/development/ocaml-modules/trace/default.nix
index dbc492efee40..4ccfa40a1c29 100644
--- a/pkgs/development/ocaml-modules/trace/default.nix
+++ b/pkgs/development/ocaml-modules/trace/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "trace";
-  version = "0.5";
+  version = "0.12";
 
   minimalOCamlVersion = "4.07";
 
   src = fetchurl {
     url = "https://github.com/c-cube/ocaml-trace/releases/download/v${version}/trace-${version}.tbz";
-    hash = "sha256-l0NvWPGBd1WR+b50WXEYfptuCUjda8MlZ/o5YngRNIg=";
+    hash = "sha256-wXPWv5Qz6e60G73doRailjc9RYZYQdy7eL/zvoq9n9g=";
   };
 
   meta = {
