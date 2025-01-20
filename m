From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.odoc-parser: 2.4.2 -> 2.4.4 Changelog: https://github.com/ocaml/odoc/releases/tag/2.4.4 Diff: https://github.com/ocaml/odoc/compare/2.4.2...2.4.4
Date: Mon, 20 Jan 2025 14:57:34 +0000
Message-ID: <375325.patch.7c093dbe4c7f@nixpkgs.nixlore.dev>
In-Reply-To: <375325@nixpkgs.nixlore.dev>
References: <375325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375325/commits/7c093dbe4c7f682882507a0bd4e0cf78b6226ce1
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc-parser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odoc-parser/default.nix b/pkgs/development/ocaml-modules/odoc-parser/default.nix
index 83f581896522..79fb3d496439 100644
--- a/pkgs/development/ocaml-modules/odoc-parser/default.nix
+++ b/pkgs/development/ocaml-modules/odoc-parser/default.nix
@@ -6,14 +6,14 @@
   astring,
   result,
   camlp-streams,
-  version ? "2.4.2",
+  version ? "2.4.4",
 }:
 
 let
   param =
     {
-      "2.4.2" = {
-        sha256 = "sha256-Vjz9uybsijDnN6nPKFoG4LuulT9I4lu7D2n3qZwrpAs=";
+      "2.4.4" = {
+        sha256 = "sha256-fiU6VbXI9hD54LSJQOza8hwBVTFDr5O0DJmMMEmeUfM=";
       };
       "2.0.0" = {
         sha256 = "sha256-QHkZ+7DrlXYdb8bsZ3dijZSqGQc0O9ymeLGIC6+zOSI=";
