From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.cow: 2.4.0 -> 2.5.0 Changelog: https://github.com/mirage/ocaml-cow/releases/tag/v2.5.0 Diff: https://github.com/mirage/ocaml-cow/compare/v2.4.0...v2.5.0
Date: Sat, 07 Jun 2025 08:01:07 +0000
Message-ID: <414675.patch.19678b8b879c@nixpkgs.nixlore.dev>
In-Reply-To: <414675@nixpkgs.nixlore.dev>
References: <414675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414675/commits/19678b8b879cd01a94bc4205a7729312efd7d343
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cow/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
index 7e9d1d1c662a..3a1faa1ea0f8 100644
--- a/pkgs/development/ocaml-modules/cow/default.nix
+++ b/pkgs/development/ocaml-modules/cow/default.nix
@@ -10,15 +10,14 @@
 }:
 
 buildDunePackage rec {
-  duneVersion = "3";
-  minimalOCamlVersion = "4.08";
-
-  version = "2.4.0";
+  version = "2.5.0";
   pname = "cow";
 
+  minimalOCamlVersion = "4.03";
+
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-cow/releases/download/v${version}/cow-v${version}.tbz";
-    sha256 = "1x77lwpskda4zyikwxh500xjn90pgdwz6jm7ca7f36pyav4vl6zx";
+    url = "https://github.com/mirage/ocaml-cow/releases/download/v${version}/cow-${version}.tbz";
+    hash = "sha256-8rNK+5oWUbi91gXvdz/66YQu5+iXp0Co8wk0Isv6b9Y=";
   };
 
   propagatedBuildInputs = [
